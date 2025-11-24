// KoDE/CI Build Spec
//
// KoDE/CI 빌드 스펙에 사용되는 yaml의 스키마를 정의
package mypackage

#Kode_ci_build_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/kode-ci-build-1.0.0.json")
	close({
		on?: #."build-condition"

		// 실행할 작업들: 독립적으로 병렬 실행됨
		jobs!: [...#job]

		// 환경변수
		environment?: [...#env]
	})

	// artifact로 지정된 .apk/.ipa 파일을 appcenter로 릴리즈
	#: "app-center-releases": [...close({
		// App ID
		"app-id"!: =~"[a-zA-Z0-9_-]+"

		// 릴리즈 그룹에 대한 Tag들을 지정
		tags?: [...=~"[a-zA-Z0-9_-]+"]
	})]

	// 빌드 실행 조건
	#: "build-condition": {
		// Push 이벤트에 의한 조건
		push?: close({
			// Push 빌드의 branch 조건
			branches?: [...string] & [_, ...]

			// Push 빌드의 tag 조건
			tags?: [...string] & [_, ...]
			commit?: {
				// commit message에 주어진 문자열을 포함한 경우만 빌드
				"message-contain"?: string
				...
			}

			// Push 빌드의 paths 조건
			"paths"?: [...string] & [_, ...]
			paths?: _
			if paths != _|_ {
				branches!: _
			}
			{}
		})

		// PullRequest 이벤트에 의한 조건
		"pull-request"?: close({
			// PR빌드의 target 브랜치 조건
			branches?: [...string] & [_, ...]

			// PR 이벤트 타입
			types?: [..."assigned" | "unassigned" | "labeled" | "unlabeled" | "opened" | "edited" | "closed" | "reopened" | "synchronize" | "converted_to_draft" | "ready_for_review" | "locked" | "unlocked" | "review_requested" | "review_request_removed" | "auto_merge_enabled" | "auto_merge_disabled"] & [_, ...]

			// PullRequest 빌드의 paths 조건
			"paths"?: [...string] & [_, ...]
			paths?: _
			if paths != _|_ {
				branches!: _
			}
			{}
		})

		// 수동빌드 대상을 위한 조건
		manual?: close({
			// 수동빌드의 대상이 되는 브랜치 조건
			branches?: [...string] & [_, ...]

			// 수동빌드의 대상이 되는 태그 조건
			tags?: [...string] & [_, ...]
		})

		// 스케줄에 의한 조건
		schedule?: close({
			// cron 표현식. unix 표현식과 quartz 표현식 사용가능
			cron!: string

			// 스케줄 빌드의 branch 조건
			branches!: [...string] & [_, ...]

			// 스케줄 빌드 zone
			zone?: string

			// 변경된 파일이 있을때만 빌드
			"build-if-changed"?: bool
		})
		...
	}

	// GitOps 방식의 K8S Deploy를 위한 manifest repo 업데이트
	#: "git-ops": close({
		// K8S manifest repo 정보
		manifest!: close({
			// repo('owner/repo')
			repo!: =~"[.a-zA-Z0-9_-]+/[.a-zA-Z0-9_-]+"

			// branch
			branch!: =~"[a-zA-Z0-9/_.@-]+"
		})

		// manifest repo를 업데이트하기 위한 명령
		update!: [...string] & [_, ...]

		// 빌드 작업에서 manifest reop로 전달할 artifacts
		"with-artifacts"?: [...string]

		// manifest repo에 git tag를 동기화할지 여부. push tag 빌드일때만 동작
		"sync-git-tag"?: bool
	})

	// 실행환경 설정
	#: "run-on": close({
		// docker image
		image?: =~"^(\\+@[a-z0-9-]+|\\+\\/[a-z0-9/-]+|[a-z0-9/._-]+)(:[a-z0-9A-Z._-]+)?$"

		// 실행에 사용할 리소스 크기 설정
		resources?: matchN(>=1, ["small" | "medium" | "large" | "xlarge" | "xxlarge" | "xxxlarge", {
			// cpu (e.g. '1.0')
			cpu!: matchN(>=1, [=~"^[0-9]+(\\.[0-9]+)?$", number])

			// memory (e.g. '500Mi', '2Gi').
			memory!: =~"^([0-9]+)(Mi|Gi)$"
			...
		}])

		// 실행환경에서 사용할 기능 설정
		use?: [..."docker"]

		// 실행환경 플랫폼
		platform?: "k8s" | "macos"

		// platform: macos 일때 사용할 agent를 선택
		selectors?: [...{
			// agent label 값
			name!: string

			// agent value를 pattern 으로 지정
			pattern?: string
			...
		}]
	})

	#env: close({
		// 환경변수 이름
		name!: =~"[a-zA-Z_][a-zA-Z_0-9]*"

		// 환경변수 값
		value!: string

		// 환경변수를 적용할 브랜치
		branch?: string
	})

	#job: {
		// 작업 이름
		name!: =~"[a-zA-Z0-9_-]{1,40}"

		// 실행할 명령 목록(순차실행)
		execute!: [...string] & [_, ...]

		// 사내 Proxy 설정
		"set-proxy"?: [..."shell" | "gradle" | "npm" | "docker" | "yarn" | "maven" | "java" | "sbt"]

		// proxy 예외할 host 목록 (ip, ip/mask, domain)
		"no-proxy-hosts"?: [...string]
		"run-on"?: #."run-on"

		// artifact로 지정할 파일 혹은 디렉토리 경로
		artifacts?: [...string]

		// 다음 빌드의 속도 향상을 위한 캐시 설정
		caches?: [...close({
			// 캐시 식별키 (repo scope)
			key!: =~"^[a-zA-Z0-9_-]{1,40}$"

			// 캐시할 파일 혹은 디렉토리 경로
			path!: string

			// 캐시 업로드 여부
			upload?: bool

			// 캐시 다운로드 여부
			download?: bool
		})]

		// git clone시 depth를 주기위한 옵션
		"git-clone"?: =~"^(shallow|deep|shallow:[0-9]+)$"

		// 최대 실행시간 (e.g. '1h', '100m')
		"max-execution-time"?: =~"^([0-9]+)(h|m)$"

		// 빌드 후처리기 설정
		"post-process"?: {
			"app-center-releases"?: #."app-center-releases"
			"git-ops"?:             #."git-ops"
			...
		}

		// html report 설정. path 경로의 html 파일을 업로드
		"html-reports"?: [...close({
			// report 이름
			name!: =~"[a-zA-Z0-9_-]+"

			// report 경로. html 확장자만 지정 가능
			path!: string
		})]
		...
	}
}
