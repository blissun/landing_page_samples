"use client";

import { useEffect, useState } from "react";
import { useParams, useRouter } from "next/navigation";
import Link from "next/link";

interface Agenda {
  title: string;
  description: string;
  duration: number;
  isCompleted?: boolean;
}

interface Resource {
  title: string;
  url: string;
}

interface MeetingData {
  id: string;
  title: string;
  description: string;
  agendas: Agenda[];
  resources: Resource[];
}

interface ParkingLotItem {
  id: string;
  content: string;
  timestamp: string;
}

interface HandRaise {
  id: string;
  name: string;
  timestamp: string;
}

export default function MeetingPage() {
  const params = useParams();
  const router = useRouter();
  const meetingId = params.id as string;

  const [meeting, setMeeting] = useState<MeetingData | null>(null);
  const [currentAgendaIndex, setCurrentAgendaIndex] = useState(0);
  const [timeRemaining, setTimeRemaining] = useState(0);
  const [isTimerRunning, setIsTimerRunning] = useState(false);
  const [parkingLot, setParkingLot] = useState<ParkingLotItem[]>([]);
  const [newParkingItem, setNewParkingItem] = useState("");
  const [handRaises, setHandRaises] = useState<HandRaise[]>([]);
  const [userName, setUserName] = useState("");

  useEffect(() => {
    // Load meeting data from localStorage
    const storedData = localStorage.getItem(`meeting-${meetingId}`);
    if (storedData) {
      const data = JSON.parse(storedData);
      setMeeting(data);
      if (data.agendas.length > 0) {
        setTimeRemaining(data.agendas[0].duration * 60);
      }
    } else {
      // Meeting not found
      router.push("/");
    }
  }, [meetingId, router]);

  useEffect(() => {
    let interval: NodeJS.Timeout;
    if (isTimerRunning && timeRemaining > 0) {
      interval = setInterval(() => {
        setTimeRemaining((prev) => {
          if (prev <= 1) {
            setIsTimerRunning(false);
            return 0;
          }
          return prev - 1;
        });
      }, 1000);
    }
    return () => clearInterval(interval);
  }, [isTimerRunning, timeRemaining]);

  const formatTime = (seconds: number) => {
    const mins = Math.floor(seconds / 60);
    const secs = seconds % 60;
    return `${mins.toString().padStart(2, "0")}:${secs.toString().padStart(2, "0")}`;
  };

  const startTimer = () => {
    setIsTimerRunning(true);
  };

  const pauseTimer = () => {
    setIsTimerRunning(false);
  };

  const resetTimer = () => {
    if (meeting && meeting.agendas[currentAgendaIndex]) {
      setTimeRemaining(meeting.agendas[currentAgendaIndex].duration * 60);
      setIsTimerRunning(false);
    }
  };

  const nextAgenda = () => {
    if (meeting && currentAgendaIndex < meeting.agendas.length - 1) {
      const nextIndex = currentAgendaIndex + 1;
      setCurrentAgendaIndex(nextIndex);
      setTimeRemaining(meeting.agendas[nextIndex].duration * 60);
      setIsTimerRunning(false);
    }
  };

  const previousAgenda = () => {
    if (currentAgendaIndex > 0) {
      const prevIndex = currentAgendaIndex - 1;
      setCurrentAgendaIndex(prevIndex);
      if (meeting) {
        setTimeRemaining(meeting.agendas[prevIndex].duration * 60);
      }
      setIsTimerRunning(false);
    }
  };

  const addParkingLotItem = () => {
    if (newParkingItem.trim()) {
      const item: ParkingLotItem = {
        id: Date.now().toString(),
        content: newParkingItem,
        timestamp: new Date().toLocaleTimeString("ko-KR"),
      };
      setParkingLot([...parkingLot, item]);
      setNewParkingItem("");
    }
  };

  const removeParkingLotItem = (id: string) => {
    setParkingLot(parkingLot.filter((item) => item.id !== id));
  };

  const raiseHand = () => {
    if (userName.trim()) {
      const handRaise: HandRaise = {
        id: Date.now().toString(),
        name: userName,
        timestamp: new Date().toLocaleTimeString("ko-KR"),
      };
      setHandRaises([...handRaises, handRaise]);
    }
  };

  const removeHandRaise = (id: string) => {
    setHandRaises(handRaises.filter((hr) => hr.id !== id));
  };

  const clearAllHandRaises = () => {
    setHandRaises([]);
  };

  if (!meeting) {
    return (
      <div className="min-h-screen bg-gray-50 dark:bg-gray-900 flex items-center justify-center">
        <div className="text-gray-600 dark:text-gray-400">로딩 중...</div>
      </div>
    );
  }

  const currentAgenda = meeting.agendas[currentAgendaIndex];
  const progress = ((currentAgendaIndex + 1) / meeting.agendas.length) * 100;

  return (
    <main className="min-h-screen bg-gray-50 dark:bg-gray-900 py-4">
      <div className="container mx-auto px-4 max-w-7xl">
        {/* Header */}
        <div className="mb-6">
          <Link
            href="/"
            className="text-blue-600 hover:text-blue-700 dark:text-blue-400 inline-block mb-4"
          >
            ← 홈으로
          </Link>
          <h1 className="text-3xl font-bold text-gray-900 dark:text-white mb-2">
            {meeting.title}
          </h1>
          {meeting.description && (
            <p className="text-gray-600 dark:text-gray-400">{meeting.description}</p>
          )}
        </div>

        {/* Progress Bar */}
        <div className="mb-6">
          <div className="flex justify-between text-sm text-gray-600 dark:text-gray-400 mb-2">
            <span>회의 진행도</span>
            <span>
              {currentAgendaIndex + 1} / {meeting.agendas.length}
            </span>
          </div>
          <div className="w-full bg-gray-200 dark:bg-gray-700 rounded-full h-2">
            <div
              className="bg-blue-600 h-2 rounded-full transition-all"
              style={{ width: `${progress}%` }}
            />
          </div>
        </div>

        <div className="grid lg:grid-cols-3 gap-6">
          {/* Main Content - Timer and Agenda */}
          <div className="lg:col-span-2 space-y-6">
            {/* Timer Section */}
            <div className="bg-white dark:bg-gray-800 rounded-lg shadow-md p-6">
              <div className="text-center mb-6">
                <h2 className="text-2xl font-bold text-gray-900 dark:text-white mb-2">
                  {currentAgenda.title}
                </h2>
                {currentAgenda.description && (
                  <p className="text-gray-600 dark:text-gray-400">
                    {currentAgenda.description}
                  </p>
                )}
              </div>

              {/* Timer Display */}
              <div className="text-center mb-6">
                <div className={`text-6xl font-bold mb-4 ${
                  timeRemaining === 0 ? "text-red-600" :
                  timeRemaining < 60 ? "text-orange-600" :
                  "text-gray-900 dark:text-white"
                }`}>
                  {formatTime(timeRemaining)}
                </div>
                <div className="text-sm text-gray-600 dark:text-gray-400">
                  예정 시간: {currentAgenda.duration}분
                </div>
              </div>

              {/* Timer Controls */}
              <div className="flex gap-3 justify-center mb-6">
                <button
                  onClick={isTimerRunning ? pauseTimer : startTimer}
                  className={`px-6 py-3 rounded-lg font-semibold transition-colors ${
                    isTimerRunning
                      ? "bg-orange-600 hover:bg-orange-700 text-white"
                      : "bg-green-600 hover:bg-green-700 text-white"
                  }`}
                >
                  {isTimerRunning ? "일시정지" : "시작"}
                </button>
                <button
                  onClick={resetTimer}
                  className="px-6 py-3 bg-gray-600 hover:bg-gray-700 text-white rounded-lg font-semibold transition-colors"
                >
                  리셋
                </button>
              </div>

              {/* Agenda Navigation */}
              <div className="flex gap-3 justify-center">
                <button
                  onClick={previousAgenda}
                  disabled={currentAgendaIndex === 0}
                  className="px-6 py-2 border border-gray-300 dark:border-gray-600 rounded-lg hover:bg-gray-50 dark:hover:bg-gray-700 disabled:opacity-50 disabled:cursor-not-allowed text-gray-900 dark:text-white"
                >
                  ← 이전 아젠다
                </button>
                <button
                  onClick={nextAgenda}
                  disabled={currentAgendaIndex === meeting.agendas.length - 1}
                  className="px-6 py-2 border border-gray-300 dark:border-gray-600 rounded-lg hover:bg-gray-50 dark:hover:bg-gray-700 disabled:opacity-50 disabled:cursor-not-allowed text-gray-900 dark:text-white"
                >
                  다음 아젠다 →
                </button>
              </div>
            </div>

            {/* All Agendas List */}
            <div className="bg-white dark:bg-gray-800 rounded-lg shadow-md p-6">
              <h3 className="text-xl font-semibold mb-4 text-gray-900 dark:text-white">
                전체 아젠다
              </h3>
              <div className="space-y-3">
                {meeting.agendas.map((agenda, index) => (
                  <div
                    key={index}
                    className={`p-4 rounded-lg border-2 transition-colors cursor-pointer ${
                      index === currentAgendaIndex
                        ? "border-blue-600 bg-blue-50 dark:bg-blue-900/20"
                        : "border-gray-200 dark:border-gray-700 hover:border-gray-300 dark:hover:border-gray-600"
                    }`}
                    onClick={() => {
                      setCurrentAgendaIndex(index);
                      setTimeRemaining(agenda.duration * 60);
                      setIsTimerRunning(false);
                    }}
                  >
                    <div className="flex justify-between items-start">
                      <div>
                        <h4 className="font-semibold text-gray-900 dark:text-white">
                          {index + 1}. {agenda.title}
                        </h4>
                        {agenda.description && (
                          <p className="text-sm text-gray-600 dark:text-gray-400 mt-1">
                            {agenda.description}
                          </p>
                        )}
                      </div>
                      <span className="text-sm text-gray-600 dark:text-gray-400 ml-4">
                        {agenda.duration}분
                      </span>
                    </div>
                  </div>
                ))}
              </div>
            </div>

            {/* Resources */}
            {meeting.resources.length > 0 && (
              <div className="bg-white dark:bg-gray-800 rounded-lg shadow-md p-6">
                <h3 className="text-xl font-semibold mb-4 text-gray-900 dark:text-white">
                  참고 자료
                </h3>
                <div className="space-y-2">
                  {meeting.resources.map((resource, index) => (
                    <a
                      key={index}
                      href={resource.url}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="block p-3 border border-gray-200 dark:border-gray-700 rounded-lg hover:bg-gray-50 dark:hover:bg-gray-700 transition-colors"
                    >
                      <div className="flex items-center gap-2">
                        <span className="text-blue-600 dark:text-blue-400">🔗</span>
                        <span className="text-gray-900 dark:text-white">{resource.title}</span>
                      </div>
                    </a>
                  ))}
                </div>
              </div>
            )}
          </div>

          {/* Side Panel - Parking Lot and Hand Raises */}
          <div className="space-y-6">
            {/* Hand Raises */}
            <div className="bg-white dark:bg-gray-800 rounded-lg shadow-md p-6">
              <h3 className="text-xl font-semibold mb-4 text-gray-900 dark:text-white">
                손들기 ({handRaises.length})
              </h3>

              <div className="mb-4">
                <div className="flex gap-2">
                  <input
                    type="text"
                    value={userName}
                    onChange={(e) => setUserName(e.target.value)}
                    onKeyPress={(e) => e.key === "Enter" && raiseHand()}
                    placeholder="이름 입력"
                    className="flex-1 px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:text-white"
                  />
                  <button
                    onClick={raiseHand}
                    className="px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-lg font-semibold"
                  >
                    ✋
                  </button>
                </div>
              </div>

              {handRaises.length > 0 && (
                <>
                  <div className="mb-3">
                    <button
                      onClick={clearAllHandRaises}
                      className="text-sm text-red-600 hover:text-red-700"
                    >
                      모두 지우기
                    </button>
                  </div>
                  <div className="space-y-2 max-h-64 overflow-y-auto">
                    {handRaises.map((hr) => (
                      <div
                        key={hr.id}
                        className="flex justify-between items-center p-3 bg-gray-50 dark:bg-gray-700 rounded-lg"
                      >
                        <div>
                          <div className="font-medium text-gray-900 dark:text-white">
                            {hr.name}
                          </div>
                          <div className="text-xs text-gray-500 dark:text-gray-400">
                            {hr.timestamp}
                          </div>
                        </div>
                        <button
                          onClick={() => removeHandRaise(hr.id)}
                          className="text-red-600 hover:text-red-700"
                        >
                          ✓
                        </button>
                      </div>
                    ))}
                  </div>
                </>
              )}

              {handRaises.length === 0 && (
                <p className="text-gray-500 dark:text-gray-400 text-sm text-center py-4">
                  손을 들어 발언을 요청하세요
                </p>
              )}
            </div>

            {/* Parking Lot */}
            <div className="bg-white dark:bg-gray-800 rounded-lg shadow-md p-6">
              <h3 className="text-xl font-semibold mb-4 text-gray-900 dark:text-white">
                파킹 롯 ({parkingLot.length})
              </h3>

              <div className="mb-4">
                <div className="flex gap-2">
                  <input
                    type="text"
                    value={newParkingItem}
                    onChange={(e) => setNewParkingItem(e.target.value)}
                    onKeyPress={(e) => e.key === "Enter" && addParkingLotItem()}
                    placeholder="나중에 논의할 주제 입력"
                    className="flex-1 px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:text-white"
                  />
                  <button
                    onClick={addParkingLotItem}
                    className="px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-lg"
                  >
                    추가
                  </button>
                </div>
              </div>

              {parkingLot.length > 0 ? (
                <div className="space-y-2 max-h-96 overflow-y-auto">
                  {parkingLot.map((item) => (
                    <div
                      key={item.id}
                      className="flex justify-between items-start p-3 bg-gray-50 dark:bg-gray-700 rounded-lg"
                    >
                      <div className="flex-1">
                        <div className="text-gray-900 dark:text-white">{item.content}</div>
                        <div className="text-xs text-gray-500 dark:text-gray-400 mt-1">
                          {item.timestamp}
                        </div>
                      </div>
                      <button
                        onClick={() => removeParkingLotItem(item.id)}
                        className="ml-2 text-red-600 hover:text-red-700"
                      >
                        ✕
                      </button>
                    </div>
                  ))}
                </div>
              ) : (
                <p className="text-gray-500 dark:text-gray-400 text-sm text-center py-4">
                  아직 추가된 항목이 없습니다
                </p>
              )}
            </div>
          </div>
        </div>
      </div>
    </main>
  );
}
