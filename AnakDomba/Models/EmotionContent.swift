//
//  EmotionContent.swift
//  AnakDomba
//
//  Created by Joshua Valentine Manik on 17/04/26.
//

import SwiftUI

struct ReflectionSection {
    let title: String
    let placeholder: String
    let isEditable: Bool
}

struct EmotionContent: Identifiable {
    let id = UUID()
    let verses: [Verse]
    let songs: [Song]
    let presenceTemplate: String
    let sections: [ReflectionSection]
    
    var randomVerse: Verse {
        verses.randomElement()!
    }
    
    var randomSong: Song {
        songs.randomElement()!
    }
    
    func getPresenceText() -> String {
        let randomRef = randomVerse.reference
        return presenceTemplate.replacingOccurrences(of: "[Ayat]", with: randomRef)
    }
}

// MARK: - Emotion Content Data
// EmotionContents.swift
// Verse entries intentionally store references only. The app displays original
// devotional prompts instead of unverified full Bible text for v1.
// Song entries are metadata references only; no lyrics or audio are shipped.

let emotionContents: [String: EmotionContent] = [

    // ─────────────────────────────────────────────
    // SENANG  –  Sukacita, syukur, pujian
    // ─────────────────────────────────────────────
    "Senang": EmotionContent(
        verses: [
            Verse(reference: "Yeremia 29:11"),
            Verse(reference: "Matius 5:12"),
            Verse(reference: "Mazmur 23:1-2"),
            Verse(reference: "Filipi 4:4"),
            Verse(reference: "Mazmur 118:24"),
            Verse(reference: "Nehemia 8:10"),
            Verse(reference: "Yohanes 15:11"),
            Verse(reference: "Roma 15:13"),
            Verse(reference: "Mazmur 16:11"),
            Verse(reference: "1 Tesalonika 5:16-18"),
            Verse(reference: "Mazmur 37:4"),
            Verse(reference: "Mazmur 126:3"),
            Verse(reference: "Zefanya 3:17"),
            Verse(reference: "Habakuk 3:18"),
            Verse(reference: "Yesaya 61:10"),
            Verse(reference: "Mazmur 30:12"),
            Verse(reference: "Roma 8:28"),
            Verse(reference: "Mazmur 9:2"),
            Verse(reference: "Yesaya 12:3"),
            Verse(reference: "Mazmur 100:2")
        ],
        songs: [
            Song(title: "Bapa Yang Kekal", artist: "Sari Simorangkir"),
            Song(title: "Nama-Mu Besar", artist: "Symphony Worship"),
            Song(title: "Bersyukurlah", artist: "True Worshippers"),
            Song(title: "Tuhan Baik", artist: "GMS Worship"),
            Song(title: "Bersorak Bagi Raja", artist: "JPCC Worship"),
            Song(title: "Indah Pada Waktunya", artist: "Nikita"),
            Song(title: "Luar Biasa", artist: "GMS Worship"),
            Song(title: "Betapa Baik Engkau Tuhan", artist: "Symphony Worship"),
            Song(title: "Mujizat Itu Nyata", artist: "Jonathan Prawira"),
            Song(title: "Sungguh Ku Bangga Bapa", artist: "Symphony Worship"),
            Song(title: "Yesus Kekuatan", artist: "True Worshippers"),
            Song(title: "Satu Hal Yang Kurindu", artist: "Symphony Worship"),
            Song(title: "Raja Mulia", artist: "JPCC Worship"),
            Song(title: "Sekarang Bersyukur", artist: "Kidung Jemaat 287b"),
            Song(title: "Aku Percaya", artist: "Sari Simorangkir"),
            Song(title: "Bersyukur Kepada Tuhan", artist: "Kidung Jemaat 299"),
            Song(title: "Berkat Bapa", artist: "GMS Worship"),
            Song(title: "Betapa Hatiku", artist: "Symphony Worship"),
            Song(title: "S'gala Puji Syukur", artist: "Symphony Worship"),
            Song(title: "Hai Kristen, Nyanyilah", artist: "Kidung Jemaat 15")
        ],
        presenceTemplate: "Tuhan, saat ini aku menyadari kehadiran-Mu di dekatku, merasakan kehangatan kasih-Mu yang menyelimuti diriku.",
        sections: [
            ReflectionSection(title: "Ucapan Syukur", placeholder: "Tulis hal yang disyukuri hari ini...", isEditable: true),
            ReflectionSection(title: "Refleksi Diri", placeholder: "Apa yang membuatmu merasa senang hari ini?", isEditable: true),
            ReflectionSection(title: "Pengakuan Diri", placeholder: "Apa yang kamu alami/lakukan sehingga merasa senang?", isEditable: true),
            ReflectionSection(title: "Refleksi Ayat", placeholder: "Apa yang diajarkan ayat ini padamu?", isEditable: true),
            ReflectionSection(title: "Resolusi", placeholder: "Langkah konkret apa yang akan kamu lakukan untuk menjadi lebih baik?", isEditable: true)
        ]
    ),

    // ─────────────────────────────────────────────
    // SEDIH  –  Penghiburan, harapan, pertolongan Tuhan
    // ─────────────────────────────────────────────
    "Sedih": EmotionContent(
        verses: [
            Verse(reference: "Mazmur 34:19"),
            Verse(reference: "Yesaya 66:13"),
            Verse(reference: "Pengkhotbah 8:14"),
            Verse(reference: "Matius 5:4"),
            Verse(reference: "2 Korintus 1:3-4"),
            Verse(reference: "Mazmur 42:11"),
            Verse(reference: "Wahyu 21:4"),
            Verse(reference: "Yesaya 43:2"),
            Verse(reference: "Mazmur 147:3"),
            Verse(reference: "1 Petrus 5:7"),
            Verse(reference: "Mazmur 46:2"),
            Verse(reference: "Mazmur 30:5"),
            Verse(reference: "Roma 8:18"),
            Verse(reference: "Mazmur 56:8"),
            Verse(reference: "Matius 11:28"),
            Verse(reference: "Mazmur 73:26"),
            Verse(reference: "Yesaya 61:3"),
            Verse(reference: "Ratapan 3:22-23"),
            Verse(reference: "Ibrani 4:15-16"),
            Verse(reference: "Roma 5:3-4")
        ],
        songs: [
            Song(title: "Pelangi Kasih", artist: "Herlin Pirena"),
            Song(title: "Bapa Engkau Sungguh Baik", artist: "Nikita"),
            Song(title: "Walau Ku Tak Dapat Melihat", artist: "Grezia Epiphania"),
            Song(title: "Saat Ku Lemah", artist: "Symphony Worship"),
            Song(title: "Datanglah Ke Takhta", artist: "Franky Sihombing"),
            Song(title: "Kupercaya Janji-Mu", artist: "NDC Worship"),
            Song(title: "Makin Dekat Tuhan", artist: "Kidung Jemaat 401"),
            Song(title: "Kekuatan Serta Penghiburan", artist: "Kidung Jemaat 332"),
            Song(title: "Dalam Yesus", artist: "Symphony Worship"),
            Song(title: "Tuhan Pasti Sanggup", artist: "Mike Mohede"),
            Song(title: "Tuhan Selalu Menolongku", artist: "Maria Shandi"),
            Song(title: "Ku Berlindung", artist: "GMS Worship"),
            Song(title: "Harapanku", artist: "Symphony Worship"),
            Song(title: "Bapa Yang Menghibur", artist: "Symphony Worship"),
            Song(title: "Biarkan Kasih-Mu", artist: "True Worshippers"),
            Song(title: "Sampai Akhir Hidupku", artist: "JPCC Worship"),
            Song(title: "Apapun Juga Menimpamu", artist: "Kidung Jemaat 438"),
            Song(title: "Seperti Yang Kau Ingini", artist: "Nikita"),
            Song(title: "Di Jalanku 'Ku Diiring", artist: "Kidung Jemaat 408"),
            Song(title: "Tenang", artist: "JPCC Worship")
        ],
        presenceTemplate: "Tuhan, saat ini aku mengambil waktu sejenak untuk hadir di hadapan-Mu dan menyadari penyertaan-Mu yang tenang di ruangan ini.",
        sections: [
            ReflectionSection(title: "Ucapan Syukur", placeholder: "Tulis hal yang disyukuri meskipun hati sedang berat...", isEditable: true),
            ReflectionSection(title: "Refleksi Diri", placeholder: "Apa yang membuatmu merasa sedih?", isEditable: true),
            ReflectionSection(title: "Pengakuan Diri", placeholder: "Apa yang kamu alami/lakukan sehingga merasa sedih?", isEditable: true),
            ReflectionSection(title: "Refleksi Ayat", placeholder: "Apa yang diajarkan ayat ini padamu?", isEditable: true),
            ReflectionSection(title: "Resolusi", placeholder: "Langkah konkret apa yang akan kamu lakukan untuk menjadi lebih baik?", isEditable: true)
        ]
    ),

    // ─────────────────────────────────────────────
    // MARAH  –  Menahan amarah, pengampunan, damai
    // ─────────────────────────────────────────────
    "Marah": EmotionContent(
        verses: [
            Verse(reference: "Efesus 4:26"),
            Verse(reference: "Amsal 20:22"),
            Verse(reference: "Yakobus 1:19-20"),
            Verse(reference: "Amsal 15:1"),
            Verse(reference: "Mazmur 37:8"),
            Verse(reference: "Kolose 3:13"),
            Verse(reference: "Matius 5:9"),
            Verse(reference: "Roma 12:17,19"),
            Verse(reference: "Amsal 16:32"),
            Verse(reference: "Efesus 4:31-32"),
            Verse(reference: "Amsal 19:11"),
            Verse(reference: "Roma 12:21"),
            Verse(reference: "Mazmur 4:5"),
            Verse(reference: "Amsal 14:29"),
            Verse(reference: "Kolose 3:8"),
            Verse(reference: "Matius 6:14"),
            Verse(reference: "Filipi 4:7"),
            Verse(reference: "1 Petrus 3:9"),
            Verse(reference: "Amsal 29:11")
        ],
        songs: [
            Song(title: "Ubah Hatiku", artist: "Franky Sihombing"),
            Song(title: "Jadikan Hatiku Bait SuciMu", artist: "Symphony Worship"),
            Song(title: "Bagimu Damai Sejahtera", artist: "Kidung Jemaat 250a"),
            Song(title: "Ampuni Aku Tuhan", artist: "Maria Shandi"),
            Song(title: "Roh-Mu Yang Hidup", artist: "JPCC Worship"),
            Song(title: "Yesus Kendali Hidupku", artist: "Symphony Worship"),
            Song(title: "Aku Bersandar Pada-Mu", artist: "Symphony Worship"),
            Song(title: "Kuserahkan", artist: "GMS Worship"),
            Song(title: "Penuhi Aku", artist: "True Worshippers"),
            Song(title: "Hanya Dekat-Mu", artist: "Symphony Worship"),
            Song(title: "Dihapuskan Dosaku", artist: "Kidung Jemaat 36"),
            Song(title: "Ajar Aku Tuhan", artist: "Symphony Worship"),
            Song(title: "Tenang", artist: "JPCC Worship"),
            Song(title: "Serikat Persaudaraan", artist: "Kidung Jemaat 249"),
            Song(title: "Mampukan Aku", artist: "GMS Worship"),
            Song(title: "Seperti Yang Kau Mau", artist: "True Worshippers"),
            Song(title: "Beri Aku Damai-Mu", artist: "Symphony Worship"),
            Song(title: "Hatiku Percaya", artist: "Edward Chen"),
            Song(title: "Suci, Suci, Suci", artist: "Kidung Jemaat 2"),
            Song(title: "Roh Kudus, Tetap Teguh", artist: "Kidung Jemaat 237")
        ],
        presenceTemplate: "Tuhan, di tengah perasaanku yang bergejolak, aku datang ke hadirat-Mu, memohon ketenangan yang hanya bisa diberikan oleh Roh Kudus-Mu.",
        sections: [
            ReflectionSection(title: "Ucapan Syukur", placeholder: "Tulis hal yang disyukuri meskipun sedang marah...", isEditable: true),
            ReflectionSection(title: "Refleksi Diri", placeholder: "Apa yang membuatmu merasa marah?", isEditable: true),
            ReflectionSection(title: "Pengakuan Diri", placeholder: "Apa yang kamu alami/lakukan sehingga merasa marah?", isEditable: true),
            ReflectionSection(title: "Refleksi Ayat", placeholder: "Apa yang diajarkan ayat ini padamu?", isEditable: true),
            ReflectionSection(title: "Resolusi", placeholder: "Langkah konkret apa yang akan kamu lakukan untuk menjadi lebih baik?", isEditable: true)
        ]
    ),

    // ─────────────────────────────────────────────
    // JIJIK  –  Kekudusan, kemurnian, menjauhi dosa
    // ─────────────────────────────────────────────
    "Jijik": EmotionContent(
        verses: [
            Verse(reference: "Roma 12:9"),
            Verse(reference: "Roma 14:20"),
            Verse(reference: "1 Yohanes 1:9"),
            Verse(reference: "Mazmur 51:10"),
            Verse(reference: "1 Korintus 6:19-20"),
            Verse(reference: "Roma 12:2"),
            Verse(reference: "2 Korintus 7:1"),
            Verse(reference: "Mazmur 119:9"),
            Verse(reference: "Amsal 4:23"),
            Verse(reference: "Ibrani 12:14"),
            Verse(reference: "Efesus 5:3"),
            Verse(reference: "Filipi 4:8"),
            Verse(reference: "1 Petrus 1:16"),
            Verse(reference: "Yakobus 4:8"),
            Verse(reference: "Roma 6:13"),
            Verse(reference: "Yohanes 15:3"),
            Verse(reference: "Galatia 5:16"),
            Verse(reference: "Mazmur 24:3-4")
        ],
        songs: [
            Song(title: "Sucikan Aku", artist: "GMS Worship"),
            Song(title: "Suci, Suci, Suci", artist: "Kidung Jemaat 2"),
            Song(title: "Perbaharui Aku", artist: "Symphony Worship"),
            Song(title: "Ubah Hatiku", artist: "Franky Sihombing"),
            Song(title: "Sucikan Hatiku", artist: "Symphony Worship"),
            Song(title: "Jadikan Aku Bait Suci-Mu", artist: "Nikita"),
            Song(title: "Penuh Dengan Roh-Mu", artist: "GMS Worship"),
            Song(title: "Kuduslah Tuhan", artist: "True Worshippers"),
            Song(title: "Dalam Kekudusan-Mu", artist: "Symphony Worship"),
            Song(title: "Murni", artist: "Symphony Worship"),
            Song(title: "Roh Kudus Kau Hadir Di Sini", artist: "Sari Simorangkir"),
            Song(title: "Api Kemuliaan-Mu", artist: "Symphony Worship"),
            Song(title: "Perbaharui Hatiku", artist: "GMS Worship"),
            Song(title: "Jadikan Aku Seperti-Mu", artist: "Symphony Worship"),
            Song(title: "Di Hadirat-Mu Ku Bersujud", artist: "Franky Sihombing"),
            Song(title: "Karya Terbesar", artist: "Sari Simorangkir"),
            Song(title: "Hati S'bagai Hamba", artist: "Sari Simorangkir"),
            Song(title: "Suci Suci Suci", artist: "JPCC Worship"),
            Song(title: "Bersih Di Hadapan-Mu", artist: "Symphony Worship"),
            Song(title: "Batu Karang Yang Teguh", artist: "Kidung Jemaat 37a")
        ],
        presenceTemplate: "Bapa, aku berdiam diri sejenak untuk menyadari kehadiran-Mu yang suci dan kudus di tempat ini, mengelilingiku dengan terang-Mu.",
        sections: [
            ReflectionSection(title: "Ucapan Syukur", placeholder: "Tulis hal yang disyukuri...", isEditable: true),
            ReflectionSection(title: "Refleksi Diri", placeholder: "Apa yang membuatmu merasa jijik?", isEditable: true),
            ReflectionSection(title: "Pengakuan Diri", placeholder: "Apa yang kamu alami/lakukan sehingga merasa jijik?", isEditable: true),
            ReflectionSection(title: "Refleksi Ayat", placeholder: "Apa yang diajarkan ayat ini padamu?", isEditable: true),
            ReflectionSection(title: "Resolusi", placeholder: "Langkah konkret apa yang akan kamu lakukan untuk menjadi lebih baik?", isEditable: true)
        ]
    ),

    // ─────────────────────────────────────────────
    // RAGU  –  Iman, kepercayaan, mengandalkan Tuhan
    // ─────────────────────────────────────────────
    "Ragu": EmotionContent(
        verses: [
            Verse(reference: "Filipi 4:6"),
            Verse(reference: "Amsal 3:5"),
            Verse(reference: "Yesaya 7:9"),
            Verse(reference: "Matius 17:20"),
            Verse(reference: "Ibrani 11:1"),
            Verse(reference: "Yohanes 20:29"),
            Verse(reference: "Roma 10:17"),
            Verse(reference: "Mazmur 27:14"),
            Verse(reference: "Markus 9:24"),
            Verse(reference: "Matius 21:22"),
            Verse(reference: "Ibrani 6:19"),
            Verse(reference: "Efesus 6:16"),
            Verse(reference: "Mazmur 91:2"),
            Verse(reference: "Yesaya 26:3"),
            Verse(reference: "Roma 8:38-39"),
            Verse(reference: "Ibrani 10:23"),
            Verse(reference: "Mazmur 25:1-2"),
            Verse(reference: "Yohanes 14:1"),
            Verse(reference: "Amsal 3:6")
        ],
        songs: [
            Song(title: "Tetap Berharap", artist: "JPCC Worship"),
            Song(title: "Ku Percaya", artist: "Sari Simorangkir"),
            Song(title: "Waktu Tuhan", artist: "NDC Worship"),
            Song(title: "Dengan Imanku", artist: "JPCC Worship"),
            Song(title: "Aku Percaya", artist: "Symphony Worship"),
            Song(title: "Yesus Kau Kebenaranku", artist: "GMS Worship"),
            Song(title: "Kupercaya Janji-Mu", artist: "NDC Worship"),
            Song(title: "Bapa Yang Setia", artist: "Symphony Worship"),
            Song(title: "Kuangkat Tanganku", artist: "JPCC Worship"),
            Song(title: "Tersembunyi Ujung Jalan", artist: "Kidung Jemaat 416"),
            Song(title: "Andalkan Tuhan", artist: "JPCC Worship"),
            Song(title: "Saat Aku Percaya", artist: "GMS Worship"),
            Song(title: "Iman Percaya", artist: "Symphony Worship"),
            Song(title: "Tak Pernah Gagal", artist: "GMS Worship"),
            Song(title: "Ku Bisa Percaya", artist: "Symphony Worship"),
            Song(title: "Setia-Mu", artist: "JPCC Worship"),
            Song(title: "Tuhan Sanggup", artist: "JPCC Worship"),
            Song(title: "Terlalu Besar", artist: "True Worshippers"),
            Song(title: "Selalu Ada Untukku", artist: "GMS Worship"),
            Song(title: "Tuhan, Pimpin AnakMu", artist: "Kidung Jemaat 413")
        ],
        presenceTemplate: "Tuhan, di tengah kebimbanganku, aku menenangkan diri untuk menyadari bahwa Engkau ada di sini, memegang kendali penuh atas hidupku.",
        sections: [
            ReflectionSection(title: "Ucapan Syukur", placeholder: "Tulis hal yang disyukuri...", isEditable: true),
            ReflectionSection(title: "Refleksi Diri", placeholder: "Apa yang membuatmu merasa ragu?", isEditable: true),
            ReflectionSection(title: "Pengakuan Diri", placeholder: "Apa yang kamu alami/lakukan sehingga merasa ragu?", isEditable: true),
            ReflectionSection(title: "Refleksi Ayat", placeholder: "Apa yang diajarkan ayat ini padamu?", isEditable: true),
            ReflectionSection(title: "Resolusi", placeholder: "Langkah konkret apa yang akan kamu lakukan untuk menjadi lebih baik?", isEditable: true)
        ]
    ),

    // ─────────────────────────────────────────────
    // TERKEJUT  –  Kedaulatan Tuhan, rencana-Nya, ketenangan
    // ─────────────────────────────────────────────
    "Terkejut": EmotionContent(
        verses: [
            Verse(reference: "Yeremia 29:11"),
            Verse(reference: "Habakuk 1:12"),
            Verse(reference: "Yesaya 55:8-9"),
            Verse(reference: "Roma 11:33"),
            Verse(reference: "Amsal 19:21"),
            Verse(reference: "Mazmur 46:2-3"),
            Verse(reference: "Yesaya 46:10"),
            Verse(reference: "Mazmur 139:14"),
            Verse(reference: "Pengkhotbah 3:11"),
            Verse(reference: "Amsal 3:5-6"),
            Verse(reference: "Ibrani 13:8"),
            Verse(reference: "Filipi 1:6"),
            Verse(reference: "Mazmur 33:11"),
            Verse(reference: "Efesus 3:20"),
            Verse(reference: "Wahyu 1:8"),
            Verse(reference: "Mazmur 31:15"),
            Verse(reference: "Amsal 16:9"),
            Verse(reference: "Mazmur 121:2")
        ],
        songs: [
            Song(title: "Ajaib Kau Tuhan", artist: "Symphony Worship"),
            Song(title: "Engkau Luar Biasa", artist: "GMS Worship"),
            Song(title: "Karya Ajaib-Mu", artist: "JPCC Worship"),
            Song(title: "Tuhan Semesta Alam", artist: "Symphony Worship"),
            Song(title: "Besar Allahku (How Great Is Our God)", artist: "JPCC Worship"),
            Song(title: "Rencana-Mu Indah", artist: "JPCC Worship"),
            Song(title: "Percaya Rencana-Mu", artist: "Symphony Worship"),
            Song(title: "Tak Terselami", artist: "True Worshippers"),
            Song(title: "Bagaimana Tidak", artist: "Symphony Worship"),
            Song(title: "Tidak Berubah", artist: "JPCC Worship"),
            Song(title: "Tuhan Tetap Tuhan", artist: "Symphony Worship"),
            Song(title: "Dalam Tangan-Mu", artist: "JPCC Worship"),
            Song(title: "Kau Yang Pegang Kendali", artist: "Symphony Worship"),
            Song(title: "Allah Peduli", artist: "Maria Shandi"),
            Song(title: "Indah Rencana-Mu", artist: "GMS Worship"),
            Song(title: "Tak Ada Yang Mustahil", artist: "Symphony Worship"),
            Song(title: "Maha Kuasa", artist: "GMS Worship"),
            Song(title: "Ia Pegang Kendali", artist: "Symphony Worship"),
            Song(title: "Kami Puji Dengan Riang", artist: "Kidung Jemaat 3"),
            Song(title: "Bila Kulihat Bintang Gemerlapan", artist: "Kidung Jemaat 64")
        ],
        presenceTemplate: "Bapa, aku menghentikan aktivitasku sejenak untuk diam di hadirat-Mu, menyadari bahwa bagi-Mu tidak ada sesuatu pun yang mengejutkan atau di luar kendali-Mu.",
        sections: [
            ReflectionSection(title: "Ucapan Syukur", placeholder: "Tulis hal yang disyukuri...", isEditable: true),
            ReflectionSection(title: "Refleksi Diri", placeholder: "Apa yang membuatmu merasa terkejut?", isEditable: true),
            ReflectionSection(title: "Pengakuan Diri", placeholder: "Apa yang kamu alami/lakukan sehingga merasa terkejut?", isEditable: true),
            ReflectionSection(title: "Refleksi Ayat", placeholder: "Apa yang diajarkan ayat ini padamu?", isEditable: true),
            ReflectionSection(title: "Resolusi", placeholder: "Langkah konkret apa yang akan kamu lakukan untuk menjadi lebih baik?", isEditable: true)
        ]
    ),

    // ─────────────────────────────────────────────
    // TAKUT  –  Perlindungan Tuhan, keberanian, jangan takut
    // ─────────────────────────────────────────────
    "Takut": EmotionContent(
        verses: [
            Verse(reference: "Yesaya 41:10"),
            Verse(reference: "Mazmur 27:1"),
            Verse(reference: "1 Yohanes 4:18"),
            Verse(reference: "Yosua 1:9"),
            Verse(reference: "Roma 8:31"),
            Verse(reference: "Mazmur 56:4"),
            Verse(reference: "Mazmur 91:4"),
            Verse(reference: "Yohanes 14:27"),
            Verse(reference: "2 Timotius 1:7"),
            Verse(reference: "Mazmur 46:1"),
            Verse(reference: "Yesaya 43:1"),
            Verse(reference: "Mazmur 23:4"),
            Verse(reference: "Ibrani 13:6"),
            Verse(reference: "Mazmur 34:5"),
            Verse(reference: "Matius 10:31"),
            Verse(reference: "Ulangan 31:8"),
            Verse(reference: "Mazmur 118:6"),
            Verse(reference: "Roma 8:15"),
            Verse(reference: "Yohanes 10:28")
        ],
        songs: [
            Song(title: "Jangan Lelah", artist: "Franky Sihombing"),
            Song(title: "Kuasa Nama Yesus", artist: "JPCC Worship"),
            Song(title: "Tuhan, Pimpin AnakMu", artist: "Kidung Jemaat 413"),
            Song(title: "Lebih Dari Pemenang", artist: "JPCC Worship"),
            Song(title: "Aku Tidak Akan Takut", artist: "Symphony Worship"),
            Song(title: "Di Dalam-Mu", artist: "Symphony Worship"),
            Song(title: "Kuat Di Dalam Tuhan", artist: "GMS Worship"),
            Song(title: "Bersama Yesus", artist: "JPCC Worship"),
            Song(title: "Sempurna Kasih-Mu", artist: "JPCC Worship"),
            Song(title: "Perlindunganku", artist: "Symphony Worship"),
            Song(title: "Kemenangan Terjadi Di Sini", artist: "NDC Worship"),
            Song(title: "Berlindung", artist: "Symphony Worship"),
            Song(title: "Yesus Pelindungku", artist: "JPCC Worship"),
            Song(title: "Tangan Bapa", artist: "Symphony Worship"),
            Song(title: "Atas Nama Yesus", artist: "GMS Worship"),
            Song(title: "Kuasa Nama-Mu", artist: "JPCC Worship"),
            Song(title: "Tempatku Berlindung", artist: "Symphony Worship"),
            Song(title: "Ada Kuasa Dalam Nama Yesus", artist: "Symphony Worship"),
            Song(title: "Tenanglah Kini Hatiku", artist: "Kidung Jemaat 410"),
            Song(title: "Mampirlah, Dengarkan Doaku", artist: "Kidung Jemaat 26")
        ],
        presenceTemplate: "Tuhan, dalam rasa gentar yang aku rasakan, aku datang berlindung di bawah naungan sayap-Mu, menyadari kehadiran-Mu yang selalu memberikan rasa aman.",
        sections: [
            ReflectionSection(title: "Ucapan Syukur", placeholder: "Tulis hal yang disyukuri meskipun sedang takut...", isEditable: true),
            ReflectionSection(title: "Refleksi Diri", placeholder: "Apa yang membuatmu merasa takut?", isEditable: true),
            ReflectionSection(title: "Pengakuan Diri", placeholder: "Apa yang kamu alami/lakukan sehingga merasa takut?", isEditable: true),
            ReflectionSection(title: "Refleksi Ayat", placeholder: "Apa yang diajarkan ayat ini padamu?", isEditable: true),
            ReflectionSection(title: "Resolusi", placeholder: "Langkah konkret apa yang akan kamu lakukan untuk menjadi lebih baik?", isEditable: true)
        ]
    )
]
