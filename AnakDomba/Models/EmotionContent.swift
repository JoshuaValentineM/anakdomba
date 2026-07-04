//
//  EmotionContent.swift
//  AnakDomba
//
//  Created by Joshua Valentine Manik on 17/04/26.
//

import Foundation

struct ReflectionSection {
    let title: String
    let placeholder: String
    let isEditable: Bool
}

struct EmotionContent: Identifiable {
    let id: String
    let verses: [Verse]
    let songs: [Song]
    let presenceTemplate: String
    let sections: [ReflectionSection]
    
    var verifiedVerses: [Verse] {
        verses.filter { $0.sourceStatus == .verified }
    }
    
    var randomVerse: Verse {
        (verifiedVerses.isEmpty ? verses : verifiedVerses).randomElement()!
    }
    
    var randomSong: Song {
        songs.randomElement()!
    }
    
    init(
        id: String,
        verses: [Verse],
        songs: [Song],
        presenceTemplate: String,
        sections: [ReflectionSection]
    ) {
        self.id = id
        self.verses = verses
        self.songs = songs
        self.presenceTemplate = presenceTemplate
        self.sections = sections
    }
    
    func getPresenceText() -> String {
        let randomRef = randomVerse.reference
        return presenceTemplate.replacingOccurrences(of: "[Ayat]", with: randomRef)
    }
}

private func commonSections(for emotion: String, gratitudePlaceholder: String = "Tulis hal yang disyukuri hari ini...") -> [ReflectionSection] {
    [
        ReflectionSection(title: "Ucapan Syukur", placeholder: gratitudePlaceholder, isEditable: true),
        ReflectionSection(title: "Refleksi Diri", placeholder: "Apa yang membuatmu merasa \(emotion.lowercased())?", isEditable: true),
        ReflectionSection(title: "Pengakuan Diri", placeholder: "Apa yang kamu alami atau lakukan sehingga merasa \(emotion.lowercased())?", isEditable: true),
        ReflectionSection(title: "Refleksi Ayat", placeholder: "Apa yang Tuhan tunjukkan melalui ayat ini?", isEditable: true),
        ReflectionSection(title: "Resolusi", placeholder: "Langkah kecil apa yang akan kamu lakukan setelah refleksi ini?", isEditable: true)
    ]
}

private func verifiedVerse(
    reference: String,
    text: String,
    prompt: String,
    themes: [ContentTheme]
) -> Verse {
    Verse(
        reference: reference,
        text: text,
        prompt: prompt,
        themes: themes,
        sourceStatus: .verified
    )
}

private func verifiedSong(
    title: String,
    artist: String,
    category: SongCategory,
    themes: [ContentTheme]
) -> Song {
    Song(
        title: title,
        artist: artist,
        category: category,
        themes: themes,
        sourceStatus: .verified
    )
}

// Full verse text uses TB © LAI 1974 and must stay below LAI usage limits.
// Song entries are metadata references only: no lyrics, audio, album art, or external playback links.
let emotionContents: [String: EmotionContent] = [
    "Senang": EmotionContent(
        id: "senang",
        verses: [
            verifiedVerse(
                reference: "Filipi 4:4",
                text: "Bersukacitalah senantiasa dalam Tuhan! Sekali lagi kukatakan: Bersukacitalah!",
                prompt: "Syukuri sukacita ini tanpa tergesa-gesa; biarkan hatimu mengarah kembali kepada Tuhan, sumber sukacita.",
                themes: [.joy, .gratitude]
            ),
            verifiedVerse(
                reference: "Mazmur 118:24",
                text: "Inilah hari yang dijadikan TUHAN, marilah kita bersorak-sorak dan bersukacita karenanya!",
                prompt: "Sebutkan satu kebaikan Tuhan yang membuat hari ini layak dirayakan.",
                themes: [.joy, .gratitude]
            ),
            verifiedVerse(
                reference: "1 Tesalonika 5:16-18",
                text: "Bersukacitalah senantiasa. Tetaplah berdoa. Mengucap syukurlah dalam segala hal, sebab itulah yang dikehendaki Allah di dalam Kristus Yesus bagi kamu.",
                prompt: "Tuliskan ucapan syukur yang sederhana, lalu bawalah sukacitamu dalam doa.",
                themes: [.joy, .gratitude, .prayer]
            )
        ],
        songs: [
            verifiedSong(title: "Sekarang Bersyukur", artist: "Kidung Jemaat 287b", category: .hymn, themes: [.gratitude, .joy]),
            verifiedSong(title: "Bersyukur Kepada Tuhan", artist: "Kidung Jemaat 299", category: .hymn, themes: [.gratitude]),
            verifiedSong(title: "Bapa Yang Kekal", artist: "Sari Simorangkir", category: .devotional, themes: [.gratitude, .trust]),
            verifiedSong(title: "Tuhan Baik", artist: "GMS Worship", category: .contemporaryWorship, themes: [.gratitude, .joy]),
            verifiedSong(title: "Bersyukurlah", artist: "True Worshippers", category: .contemporaryWorship, themes: [.gratitude, .joy]),
            verifiedSong(title: "Hai Kristen, Nyanyilah", artist: "Kidung Jemaat 15", category: .hymn, themes: [.joy, .gratitude])
        ],
        presenceTemplate: "Tuhan, saat ini aku menyadari kehadiran-Mu di dekatku dan menerima sukacita ini sebagai anugerah dari-Mu.",
        sections: commonSections(for: "senang")
    ),
    
    "Sedih": EmotionContent(
        id: "sedih",
        verses: [
            verifiedVerse(
                reference: "Matius 5:4",
                text: "Berbahagialah orang yang berdukacita, karena mereka akan dihibur.",
                prompt: "Datanglah kepada Tuhan dengan dukacitamu; tidak semua air mata perlu dijelaskan sebelum diterima.",
                themes: [.comfort, .hope]
            ),
            verifiedVerse(
                reference: "Matius 11:28",
                text: "Marilah kepada-Ku, semua yang letih lesu dan berbeban berat, Aku akan memberi kelegaan kepadamu.",
                prompt: "Sebutkan beban yang paling terasa hari ini, lalu bayangkan kamu menyerahkannya kepada Kristus.",
                themes: [.comfort, .surrender]
            ),
            verifiedVerse(
                reference: "1 Petrus 5:7",
                text: "Serahkanlah segala kekuatiranmu kepada-Nya, sebab Ia yang memelihara kamu.",
                prompt: "Tuliskan kekhawatiran yang ingin kamu letakkan di tangan Tuhan.",
                themes: [.comfort, .trust, .surrender]
            )
        ],
        songs: [
            verifiedSong(title: "Kekuatan Serta Penghiburan", artist: "Kidung Jemaat 332", category: .hymn, themes: [.comfort, .hope]),
            verifiedSong(title: "Makin Dekat Tuhan", artist: "Kidung Jemaat 401", category: .hymn, themes: [.comfort, .surrender]),
            verifiedSong(title: "Pelangi Kasih", artist: "Herlin Pirena", category: .devotional, themes: [.hope, .comfort]),
            verifiedSong(title: "Walau Ku Tak Dapat Melihat", artist: "Grezia Epiphania", category: .devotional, themes: [.trust, .hope]),
            verifiedSong(title: "Tenang", artist: "JPCC Worship", category: .contemporaryWorship, themes: [.peace, .comfort]),
            verifiedSong(title: "Tuhan Selalu Menolongku", artist: "Maria Shandi", category: .devotional, themes: [.comfort, .trust])
        ],
        presenceTemplate: "Tuhan, aku datang dengan hati yang berat dan mengambil waktu untuk menyadari bahwa Engkau dekat dalam kesedihan ini.",
        sections: commonSections(for: "sedih", gratitudePlaceholder: "Tulis hal kecil yang masih bisa kamu syukuri meskipun hati sedang berat...")
    ),
    
    "Marah": EmotionContent(
        id: "marah",
        verses: [
            verifiedVerse(
                reference: "Efesus 4:26",
                text: "Apabila kamu menjadi marah, janganlah kamu berbuat dosa: janganlah matahari terbenam, sebelum padam amarahmu",
                prompt: "Akui marahmu dengan jujur, lalu minta Tuhan menjaga agar marah itu tidak berubah menjadi dosa.",
                themes: [.patience, .wisdom]
            ),
            verifiedVerse(
                reference: "Amsal 15:1",
                text: "Jawaban yang lemah lembut meredakan kegeraman, tetapi perkataan yang pedas membangkitkan marah.",
                prompt: "Pikirkan satu respons lembut yang bisa kamu pilih sebelum berbicara atau bertindak.",
                themes: [.peace, .wisdom, .patience]
            ),
            verifiedVerse(
                reference: "Yakobus 1:19-20",
                text: "Hai saudara-saudara yang kukasihi, ingatlah hal ini: setiap orang hendaklah cepat untuk mendengar, tetapi lambat untuk berkata-kata, dan juga lambat untuk marah; sebab amarah manusia tidak mengerjakan kebenaran di hadapan Allah.",
                prompt: "Perhatikan apa yang perlu kamu dengar lebih dulu sebelum menjawab.",
                themes: [.patience, .wisdom, .discernment]
            )
        ],
        songs: [
            verifiedSong(title: "Bagimu Damai Sejahtera", artist: "Kidung Jemaat 250a", category: .hymn, themes: [.peace]),
            verifiedSong(title: "Serikat Persaudaraan", artist: "Kidung Jemaat 249", category: .hymn, themes: [.peace, .forgiveness]),
            verifiedSong(title: "Ubah Hatiku", artist: "Franky Sihombing", category: .devotional, themes: [.surrender, .forgiveness]),
            verifiedSong(title: "Ampuni Aku Tuhan", artist: "Maria Shandi", category: .devotional, themes: [.forgiveness, .surrender]),
            verifiedSong(title: "Roh-Mu Yang Hidup", artist: "JPCC Worship", category: .contemporaryWorship, themes: [.surrender, .peace]),
            verifiedSong(title: "Seperti Yang Kau Mau", artist: "True Worshippers", category: .contemporaryWorship, themes: [.surrender, .wisdom])
        ],
        presenceTemplate: "Tuhan, di tengah perasaanku yang bergejolak, aku berhenti sejenak dan memohon damai-Mu menuntun hatiku.",
        sections: commonSections(for: "marah", gratitudePlaceholder: "Tulis hal yang masih bisa kamu syukuri di tengah kemarahan ini...")
    ),
    
    "Jijik": EmotionContent(
        id: "jijik",
        verses: [
            verifiedVerse(
                reference: "Roma 12:9",
                text: "Hendaklah kasih itu jangan pura-pura! Jauhilah yang jahat dan lakukanlah yang baik.",
                prompt: "Bedakan hal yang perlu kamu jauhi dari orang yang tetap perlu kamu pandang dengan kasih.",
                themes: [.discernment, .purity, .wisdom]
            ),
            verifiedVerse(
                reference: "1 Yohanes 1:9",
                text: "Jika kita mengaku dosa kita, maka Ia adalah setia dan adil, sehingga Ia akan mengampuni segala dosa kita dan menyucikan kita dari segala kejahatan.",
                prompt: "Bawalah rasa tidak nyaman ini kepada Tuhan, termasuk bagian diri yang membutuhkan pemulihan.",
                themes: [.purity, .forgiveness, .surrender]
            ),
            verifiedVerse(
                reference: "Filipi 4:8",
                text: "Jadi akhirnya, saudara-saudara, semua yang benar, semua yang mulia, semua yang adil, semua yang suci, semua yang manis, semua yang sedap didengar, semua yang disebut kebajikan dan patut dipuji, pikirkanlah semuanya itu.",
                prompt: "Pilih satu hal yang benar dan murni untuk kamu renungkan hari ini.",
                themes: [.purity, .wisdom, .discernment]
            )
        ],
        songs: [
            verifiedSong(title: "Suci, Suci, Suci", artist: "Kidung Jemaat 2", category: .hymn, themes: [.purity, .surrender]),
            verifiedSong(title: "Batu Karang Yang Teguh", artist: "Kidung Jemaat 37a", category: .hymn, themes: [.trust, .purity]),
            verifiedSong(title: "Sucikan Aku", artist: "GMS Worship", category: .contemporaryWorship, themes: [.purity, .surrender]),
            verifiedSong(title: "Ubah Hatiku", artist: "Franky Sihombing", category: .devotional, themes: [.surrender, .purity]),
            verifiedSong(title: "Perbaharui Aku", artist: "Symphony Worship", category: .contemporaryWorship, themes: [.purity, .surrender]),
            verifiedSong(title: "Di Hadirat-Mu Ku Bersujud", artist: "Franky Sihombing", category: .devotional, themes: [.surrender, .prayer])
        ],
        presenceTemplate: "Bapa, aku datang kepada-Mu dengan rasa tidak nyaman ini dan memohon hati yang jernih untuk membedakan yang baik.",
        sections: commonSections(for: "jijik", gratitudePlaceholder: "Tulis hal yang menolongmu tetap melihat kebaikan Tuhan...")
    ),
    
    "Ragu": EmotionContent(
        id: "ragu",
        verses: [
            verifiedVerse(
                reference: "Amsal 3:5-6",
                text: "Percayalah kepada TUHAN dengan segenap hatimu, dan janganlah bersandar kepada pengertianmu sendiri. Akuilah Dia dalam segala lakumu, maka Ia akan meluruskan jalanmu.",
                prompt: "Sebutkan satu hal yang belum jelas, lalu serahkan kebutuhanmu untuk mengerti semuanya kepada Tuhan.",
                themes: [.trust, .wisdom, .surrender]
            ),
            verifiedVerse(
                reference: "Ibrani 11:1",
                text: "Iman adalah dasar dari segala sesuatu yang kita harapkan dan bukti dari segala sesuatu yang tidak kita lihat.",
                prompt: "Tanyakan: apa yang masih bisa kupercaya, meskipun belum semuanya terlihat?",
                themes: [.faith, .hope, .trust]
            ),
            verifiedVerse(
                reference: "Mazmur 27:14",
                text: "Nantikanlah TUHAN! Kuatkanlah dan teguhkanlah hatimu! Ya, nantikanlah TUHAN!",
                prompt: "Biarkan keraguan ini menjadi latihan menanti, bukan alasan untuk menyerah.",
                themes: [.trust, .hope, .courage]
            )
        ],
        songs: [
            verifiedSong(title: "Tuhan, Pimpin Anak-Mu", artist: "Kidung Jemaat 413", category: .hymn, themes: [.trust, .guidance]),
            verifiedSong(title: "Tersembunyi Ujung Jalan", artist: "Kidung Jemaat 416", category: .hymn, themes: [.trust, .hope]),
            verifiedSong(title: "Ku Percaya", artist: "Sari Simorangkir", category: .devotional, themes: [.trust, .faith]),
            verifiedSong(title: "Kupercaya Janji-Mu", artist: "NDC Worship", category: .contemporaryWorship, themes: [.trust, .hope]),
            verifiedSong(title: "Tetap Berharap", artist: "JPCC Worship", category: .contemporaryWorship, themes: [.hope, .trust]),
            verifiedSong(title: "Waktu Tuhan", artist: "NDC Worship", category: .contemporaryWorship, themes: [.trust, .surrender])
        ],
        presenceTemplate: "Tuhan, di tengah kebimbanganku, aku menenangkan diri dan mengakui bahwa Engkau tetap memegang hidupku.",
        sections: commonSections(for: "ragu", gratitudePlaceholder: "Tulis hal yang tetap bisa kamu syukuri meskipun belum yakin...")
    ),
    
    "Terkejut": EmotionContent(
        id: "terkejut",
        verses: [
            verifiedVerse(
                reference: "Amsal 19:21",
                text: "Banyaklah rancangan di hati manusia, tetapi keputusan TUHANlah yang terlaksana.",
                prompt: "Sadari bagian hidup yang berubah mendadak, lalu serahkan kembali rencana itu kepada Tuhan.",
                themes: [.surrender, .trust, .wisdom]
            ),
            verifiedVerse(
                reference: "Ibrani 13:8",
                text: "Yesus Kristus tetap sama, baik kemarin maupun hari ini dan sampai selama-lamanya.",
                prompt: "Saat keadaan berubah, ingat satu hal tentang Kristus yang tetap sama.",
                themes: [.trust, .peace]
            ),
            verifiedVerse(
                reference: "Roma 11:33",
                text: "O, alangkah dalamnya kekayaan, hikmat dan pengetahuan Allah! Sungguh tak terselidiki keputusan-keputusan-Nya dan sungguh tak terselami jalan-jalan-Nya!",
                prompt: "Izinkan dirimu tidak langsung memahami semuanya; bawalah rasa heran itu ke hadapan hikmat Tuhan.",
                themes: [.wisdom, .trust, .discernment]
            )
        ],
        songs: [
            verifiedSong(title: "Bila Topan K'ras Melanda Hidupmu", artist: "Kidung Jemaat 439", category: .hymn, themes: [.trust, .hope]),
            verifiedSong(title: "Di Jalanku 'Ku Diiring", artist: "Kidung Jemaat 408", category: .hymn, themes: [.trust, .comfort]),
            verifiedSong(title: "Indah Pada Waktunya", artist: "Nikita", category: .devotional, themes: [.trust, .hope]),
            verifiedSong(title: "Waktu Tuhan", artist: "NDC Worship", category: .contemporaryWorship, themes: [.trust, .surrender]),
            verifiedSong(title: "Tak Terbatas", artist: "NDC Worship", category: .contemporaryWorship, themes: [.trust, .wisdom]),
            verifiedSong(title: "Sampai Akhir Hidupku", artist: "JPCC Worship", category: .contemporaryWorship, themes: [.trust, .surrender])
        ],
        presenceTemplate: "Tuhan, saat sesuatu terasa tiba-tiba, aku berhenti sejenak dan mengingat bahwa Engkau tidak berubah.",
        sections: commonSections(for: "terkejut", gratitudePlaceholder: "Tulis hal yang masih bisa kamu pegang saat keadaan terasa mengejutkan...")
    ),
    
    "Takut": EmotionContent(
        id: "takut",
        verses: [
            verifiedVerse(
                reference: "Mazmur 27:1",
                text: "TUHAN adalah terangku dan keselamatanku, kepada siapakah aku harus takut? TUHAN adalah benteng hidupku, terhadap siapakah aku harus gemetar?",
                prompt: "Sebutkan ketakutanmu, lalu letakkan di hadapan Tuhan yang menjadi terang dan benteng hidupmu.",
                themes: [.courage, .trust, .peace]
            ),
            verifiedVerse(
                reference: "Yohanes 14:27",
                text: "Damai sejahtera Kutinggalkan bagimu. Damai sejahtera-Ku Kuberikan kepadamu, dan apa yang Kuberikan tidak seperti yang diberikan oleh dunia kepadamu. Janganlah gelisah dan gentar hatimu.",
                prompt: "Tarik napas perlahan dan terima damai Kristus sebagai pemberian, bukan sesuatu yang harus kamu hasilkan sendiri.",
                themes: [.peace, .courage, .trust]
            ),
            verifiedVerse(
                reference: "2 Timotius 1:7",
                text: "Sebab Allah memberikan kepada kita bukan roh ketakutan, melainkan roh yang membangkitkan kekuatan, kasih dan ketertiban.",
                prompt: "Tanyakan langkah kecil apa yang lahir dari kekuatan, kasih, dan ketertiban, bukan dari takut.",
                themes: [.courage, .wisdom, .peace]
            )
        ],
        songs: [
            verifiedSong(title: "Allah Jadi Benteng Kukuh", artist: "Kidung Jemaat 250", category: .hymn, themes: [.courage, .trust]),
            verifiedSong(title: "Tuhan, Pimpin Anak-Mu", artist: "Kidung Jemaat 413", category: .hymn, themes: [.trust, .courage]),
            verifiedSong(title: "Jangan Lelah", artist: "Franky Sihombing", category: .devotional, themes: [.courage, .hope]),
            verifiedSong(title: "Kuasa Nama Yesus", artist: "JPCC Worship", category: .contemporaryWorship, themes: [.courage, .trust]),
            verifiedSong(title: "Di Dalam-Mu", artist: "Symphony Worship", category: .contemporaryWorship, themes: [.trust, .peace]),
            verifiedSong(title: "Lebih Dari Pemenang", artist: "JPCC Worship", category: .contemporaryWorship, themes: [.courage, .hope])
        ],
        presenceTemplate: "Tuhan, aku datang dengan rasa takut ini dan mengingat bahwa damai-Mu lebih dekat daripada ancamanku.",
        sections: commonSections(for: "takut", gratitudePlaceholder: "Tulis hal yang menolongmu melihat penyertaan Tuhan hari ini...")
    )
]
