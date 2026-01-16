import Link from "next/link";

export default function Home() {
  return (
    <main className="min-h-screen bg-gradient-to-b from-blue-50 to-white dark:from-gray-900 dark:to-gray-800">
      <div className="container mx-auto px-4 py-16">
        {/* Hero Section */}
        <div className="text-center mb-16">
          <h1 className="text-5xl font-bold mb-4 text-gray-900 dark:text-white">
            회의 서포트
          </h1>
          <p className="text-xl text-gray-600 dark:text-gray-300 mb-8">
            효율적인 회의 진행을 위한 올인원 도구
          </p>
          <Link
            href="/meeting/create"
            className="inline-block bg-blue-600 hover:bg-blue-700 text-white font-semibold px-8 py-3 rounded-lg transition-colors"
          >
            새 회의 만들기
          </Link>
        </div>

        {/* Features Section */}
        <div className="grid md:grid-cols-3 gap-8 max-w-5xl mx-auto">
          <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow-md">
            <div className="text-3xl mb-4">⏱️</div>
            <h3 className="text-xl font-semibold mb-2 text-gray-900 dark:text-white">
              타임 박싱
            </h3>
            <p className="text-gray-600 dark:text-gray-300">
              각 아젠다별 시간을 설정하고 관리하여 회의 시간을 효율적으로 활용하세요.
            </p>
          </div>

          <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow-md">
            <div className="text-3xl mb-4">📝</div>
            <h3 className="text-xl font-semibold mb-2 text-gray-900 dark:text-white">
              파킹 롯
            </h3>
            <p className="text-gray-600 dark:text-gray-300">
              회의 중 떠오른 추가 주제를 기록하고 나중에 다룰 수 있도록 관리하세요.
            </p>
          </div>

          <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow-md">
            <div className="text-3xl mb-4">✋</div>
            <h3 className="text-xl font-semibold mb-2 text-gray-900 dark:text-white">
              손들기
            </h3>
            <p className="text-gray-600 dark:text-gray-300">
              발언 순서를 정리하고 모든 참가자가 의견을 나눌 수 있도록 지원합니다.
            </p>
          </div>
        </div>

        {/* How it works */}
        <div className="mt-16 max-w-3xl mx-auto">
          <h2 className="text-3xl font-bold text-center mb-8 text-gray-900 dark:text-white">
            사용 방법
          </h2>
          <div className="space-y-4">
            <div className="flex items-start gap-4">
              <div className="bg-blue-600 text-white rounded-full w-8 h-8 flex items-center justify-center flex-shrink-0 font-semibold">
                1
              </div>
              <div>
                <h4 className="font-semibold text-gray-900 dark:text-white">회의 만들기</h4>
                <p className="text-gray-600 dark:text-gray-300">
                  회의 제목, 아젠다, 시간을 설정하고 참고 자료 링크를 추가하세요.
                </p>
              </div>
            </div>
            <div className="flex items-start gap-4">
              <div className="bg-blue-600 text-white rounded-full w-8 h-8 flex items-center justify-center flex-shrink-0 font-semibold">
                2
              </div>
              <div>
                <h4 className="font-semibold text-gray-900 dark:text-white">회의 진행</h4>
                <p className="text-gray-600 dark:text-gray-300">
                  타이머를 시작하고 아젠다를 따라 회의를 진행하세요.
                </p>
              </div>
            </div>
            <div className="flex items-start gap-4">
              <div className="bg-blue-600 text-white rounded-full w-8 h-8 flex items-center justify-center flex-shrink-0 font-semibold">
                3
              </div>
              <div>
                <h4 className="font-semibold text-gray-900 dark:text-white">효율적인 관리</h4>
                <p className="text-gray-600 dark:text-gray-300">
                  파킹 롯과 손들기 기능으로 체계적으로 회의를 관리하세요.
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
  );
}
