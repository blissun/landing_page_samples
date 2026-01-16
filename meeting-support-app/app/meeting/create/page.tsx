"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";

interface AgendaForm {
  title: string;
  description: string;
  duration: number;
}

interface ResourceForm {
  title: string;
  url: string;
}

export default function CreateMeeting() {
  const router = useRouter();
  const [meetingTitle, setMeetingTitle] = useState("");
  const [meetingDescription, setMeetingDescription] = useState("");
  const [agendas, setAgendas] = useState<AgendaForm[]>([
    { title: "", description: "", duration: 10 },
  ]);
  const [resources, setResources] = useState<ResourceForm[]>([
    { title: "", url: "" },
  ]);

  const addAgenda = () => {
    setAgendas([...agendas, { title: "", description: "", duration: 10 }]);
  };

  const removeAgenda = (index: number) => {
    setAgendas(agendas.filter((_, i) => i !== index));
  };

  const updateAgenda = (index: number, field: keyof AgendaForm, value: string | number) => {
    const newAgendas = [...agendas];
    newAgendas[index] = { ...newAgendas[index], [field]: value };
    setAgendas(newAgendas);
  };

  const addResource = () => {
    setResources([...resources, { title: "", url: "" }]);
  };

  const removeResource = (index: number) => {
    setResources(resources.filter((_, i) => i !== index));
  };

  const updateResource = (index: number, field: keyof ResourceForm, value: string) => {
    const newResources = [...resources];
    newResources[index] = { ...newResources[index], [field]: value };
    setResources(newResources);
  };

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();

    // Generate a simple ID (in real app, this would come from backend)
    const meetingId = Date.now().toString();

    // Store meeting data in localStorage for demo purposes
    const meetingData = {
      id: meetingId,
      title: meetingTitle,
      description: meetingDescription,
      agendas: agendas.filter(a => a.title.trim()),
      resources: resources.filter(r => r.title.trim() && r.url.trim()),
      createdAt: new Date().toISOString(),
    };

    localStorage.setItem(`meeting-${meetingId}`, JSON.stringify(meetingData));

    // Navigate to meeting page
    router.push(`/meeting/${meetingId}`);
  };

  const totalDuration = agendas.reduce((sum, agenda) => sum + (agenda.duration || 0), 0);

  return (
    <main className="min-h-screen bg-gray-50 dark:bg-gray-900 py-8">
      <div className="container mx-auto px-4 max-w-4xl">
        <div className="mb-6">
          <Link
            href="/"
            className="text-blue-600 hover:text-blue-700 dark:text-blue-400 dark:hover:text-blue-300"
          >
            ← 홈으로 돌아가기
          </Link>
        </div>

        <div className="bg-white dark:bg-gray-800 rounded-lg shadow-md p-8">
          <h1 className="text-3xl font-bold mb-6 text-gray-900 dark:text-white">
            새 회의 만들기
          </h1>

          <form onSubmit={handleSubmit} className="space-y-8">
            {/* Meeting Info */}
            <div className="space-y-4">
              <h2 className="text-xl font-semibold text-gray-900 dark:text-white">
                회의 정보
              </h2>
              <div>
                <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                  회의 제목 *
                </label>
                <input
                  type="text"
                  required
                  value={meetingTitle}
                  onChange={(e) => setMeetingTitle(e.target.value)}
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent dark:bg-gray-700 dark:border-gray-600 dark:text-white"
                  placeholder="회의 제목을 입력하세요"
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                  회의 설명
                </label>
                <textarea
                  value={meetingDescription}
                  onChange={(e) => setMeetingDescription(e.target.value)}
                  rows={3}
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent dark:bg-gray-700 dark:border-gray-600 dark:text-white"
                  placeholder="회의 목적과 개요를 입력하세요"
                />
              </div>
            </div>

            {/* Agendas */}
            <div className="space-y-4">
              <div className="flex justify-between items-center">
                <h2 className="text-xl font-semibold text-gray-900 dark:text-white">
                  아젠다
                </h2>
                <div className="text-sm text-gray-600 dark:text-gray-400">
                  총 예상 시간: {totalDuration}분
                </div>
              </div>

              {agendas.map((agenda, index) => (
                <div key={index} className="border border-gray-200 dark:border-gray-700 rounded-lg p-4">
                  <div className="flex justify-between items-start mb-3">
                    <h3 className="font-medium text-gray-900 dark:text-white">
                      아젠다 {index + 1}
                    </h3>
                    {agendas.length > 1 && (
                      <button
                        type="button"
                        onClick={() => removeAgenda(index)}
                        className="text-red-600 hover:text-red-700 text-sm"
                      >
                        삭제
                      </button>
                    )}
                  </div>
                  <div className="space-y-3">
                    <input
                      type="text"
                      required
                      value={agenda.title}
                      onChange={(e) => updateAgenda(index, "title", e.target.value)}
                      className="w-full px-3 py-2 border border-gray-300 rounded focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:border-gray-600 dark:text-white"
                      placeholder="아젠다 제목"
                    />
                    <input
                      type="text"
                      value={agenda.description}
                      onChange={(e) => updateAgenda(index, "description", e.target.value)}
                      className="w-full px-3 py-2 border border-gray-300 rounded focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:border-gray-600 dark:text-white"
                      placeholder="아젠다 설명 (선택)"
                    />
                    <div>
                      <label className="block text-sm text-gray-600 dark:text-gray-400 mb-1">
                        예상 시간 (분)
                      </label>
                      <input
                        type="number"
                        min="1"
                        value={agenda.duration}
                        onChange={(e) => updateAgenda(index, "duration", parseInt(e.target.value) || 0)}
                        className="w-32 px-3 py-2 border border-gray-300 rounded focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:border-gray-600 dark:text-white"
                      />
                    </div>
                  </div>
                </div>
              ))}

              <button
                type="button"
                onClick={addAgenda}
                className="w-full py-2 border-2 border-dashed border-gray-300 dark:border-gray-600 rounded-lg text-gray-600 dark:text-gray-400 hover:border-blue-500 hover:text-blue-500 transition-colors"
              >
                + 아젠다 추가
              </button>
            </div>

            {/* Resources */}
            <div className="space-y-4">
              <h2 className="text-xl font-semibold text-gray-900 dark:text-white">
                참고 자료
              </h2>

              {resources.map((resource, index) => (
                <div key={index} className="border border-gray-200 dark:border-gray-700 rounded-lg p-4">
                  <div className="flex justify-between items-start mb-3">
                    <h3 className="font-medium text-gray-900 dark:text-white">
                      자료 {index + 1}
                    </h3>
                    <button
                      type="button"
                      onClick={() => removeResource(index)}
                      className="text-red-600 hover:text-red-700 text-sm"
                    >
                      삭제
                    </button>
                  </div>
                  <div className="space-y-3">
                    <input
                      type="text"
                      value={resource.title}
                      onChange={(e) => updateResource(index, "title", e.target.value)}
                      className="w-full px-3 py-2 border border-gray-300 rounded focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:border-gray-600 dark:text-white"
                      placeholder="자료 제목"
                    />
                    <input
                      type="url"
                      value={resource.url}
                      onChange={(e) => updateResource(index, "url", e.target.value)}
                      className="w-full px-3 py-2 border border-gray-300 rounded focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:border-gray-600 dark:text-white"
                      placeholder="URL (https://...)"
                    />
                  </div>
                </div>
              ))}

              <button
                type="button"
                onClick={addResource}
                className="w-full py-2 border-2 border-dashed border-gray-300 dark:border-gray-600 rounded-lg text-gray-600 dark:text-gray-400 hover:border-blue-500 hover:text-blue-500 transition-colors"
              >
                + 자료 추가
              </button>
            </div>

            {/* Submit */}
            <div className="flex gap-4">
              <Link
                href="/"
                className="flex-1 py-3 px-6 border border-gray-300 rounded-lg text-gray-700 hover:bg-gray-50 transition-colors text-center dark:border-gray-600 dark:text-gray-300 dark:hover:bg-gray-700"
              >
                취소
              </Link>
              <button
                type="submit"
                className="flex-1 py-3 px-6 bg-blue-600 hover:bg-blue-700 text-white rounded-lg font-semibold transition-colors"
              >
                회의 시작하기
              </button>
            </div>
          </form>
        </div>
      </div>
    </main>
  );
}
