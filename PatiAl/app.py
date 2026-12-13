import streamlit as st
import sqlite3
import os
import uuid
from datetime import datetime
from PIL import Image
from ultralytics import YOLO

# ==========================================
# SAYFA AYARLARI
# ==========================================

st.set_page_config(
    page_title="PatiAI | Akıllı Hayvan Asistanı",
    page_icon="🐾",
    layout="wide"
)

# ==========================================
# KLASÖRLER
# ==========================================

FOTOGRAF_KLASORU = "hayvan_fotograflari"
ANALIZ_KLASORU = "analiz_fotograflari"

os.makedirs(FOTOGRAF_KLASORU, exist_ok=True)
os.makedirs(ANALIZ_KLASORU, exist_ok=True)

# ==========================================
# VERİTABANI
# ==========================================

baglanti = sqlite3.connect("patiai.db")
cursor = baglanti.cursor()

cursor.execute("""
CREATE TABLE IF NOT EXISTS hayvanlar (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    ad TEXT,
    tur TEXT,
    yas INTEGER,
    cinsiyet TEXT,
    sahip TEXT
)
""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS yardimlar (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tur TEXT,
    konum TEXT,
    aciklama TEXT
)
""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS asilar (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    hayvan TEXT,
    asi_adi TEXT,
    tarih TEXT
)
""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS fotograflar (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    dosya_adi TEXT,
    dosya_yolu TEXT,
    tarih TEXT
)
""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS analizler (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    fotograf_id INTEGER,
    hayvan_turu TEXT,
    guven_orani REAL,
    analiz_tarihi TEXT,
    sonuc TEXT
)
""")

baglanti.commit()

# ==========================================
# YAPAY ZEKÂ MODELİ
# ==========================================

@st.cache_resource
def modeli_yukle():
    return YOLO("yolov8n.pt")


# ==========================================
# TASARIM
# ==========================================

st.markdown("""
<style>

.stApp {
    background-color: #fff8f5;
    color: #49313b;
}

h1, h2, h3, h4 {
    color: #713e50 !important;
}

p, label, li {
    color: #49313b !important;
}

section[data-testid="stSidebar"] {
    background-color: #f8e5e9;
}

section[data-testid="stSidebar"] * {
    color: #713e50 !important;
}

.stTextInput input,
.stNumberInput input,
.stTextArea textarea {
    background-color: white !important;
    color: #49313b !important;
    border: 1px solid #dba6b5;
}

.stSelectbox div[data-baseweb="select"] {
    background-color: white;
    color: #49313b;
}

.stButton button,
.stFormSubmitButton button {
    background-color: #c96f88 !important;
    color: white !important;
    border-radius: 10px;
    border: none;
    height: 45px;
    font-weight: bold;
}

.kart {
    background-color: white;
    padding: 25px;
    border-radius: 15px;
    border: 1px solid #f1d9df;
    text-align: center;
}

.baslik {
    background-color: #f5dce3;
    padding: 35px;
    border-radius: 20px;
    text-align: center;
}

</style>
""", unsafe_allow_html=True)


# ==========================================
# SOL MENÜ
# ==========================================

st.sidebar.title("🐾 PATİAI")
st.sidebar.caption("Hayvan Dostlarımız İçin")

sayfa = st.sidebar.radio(
    "MENÜ",
    [
        "Ana Sayfa",
        "Hayvan Kayıt",
        "Hayvan Listesi",
        "Yapay Zekâ ile Tanıma",
        "Analiz Geçmişi",
        "Sağlık Analizi",
        "Aşı ve Bakım Takibi",
        "Beslenme Asistanı",
        "Sokak Hayvanlarına Yardım",
        "Raporlar"
    ]
)


# ==========================================
# ANA SAYFA
# ==========================================

if sayfa == "Ana Sayfa":

    st.markdown("""
    <div class="baslik">
        <h1>🐾 PATİAI</h1>
        <h3>Akıllı Hayvan Sağlığı ve Bakım Asistanı</h3>
        <p>Onlar konuşamaz, biz onlar için teknolojiyi konuştururuz.</p>
    </div>
    """, unsafe_allow_html=True)

    cursor.execute("SELECT COUNT(*) FROM hayvanlar")
    hayvan_sayisi = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM yardimlar")
    yardim_sayisi = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM fotograflar")
    fotograf_sayisi = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM analizler")
    analiz_sayisi = cursor.fetchone()[0]

    col1, col2, col3, col4 = st.columns(4)

    col1.metric("🐶 Kayıtlı Hayvan", hayvan_sayisi)
    col2.metric("🏡 Yardım Bildirimi", yardim_sayisi)
    col3.metric("📸 Fotoğraf", fotograf_sayisi)
    col4.metric("🤖 Yapılan Analiz", analiz_sayisi)

    st.divider()

    st.header("PatiAI Sistem Özellikleri")

    c1, c2 = st.columns(2)

    with c1:
        st.markdown("""
        <div class="kart">
        <h2>🤖 Yapay Zekâ</h2>
        <p>Fotoğraftan kedi ve köpek algılama.</p>
        </div>
        """, unsafe_allow_html=True)

        st.write("")

        st.markdown("""
        <div class="kart">
        <h2>💉 Sağlık Takibi</h2>
        <p>Aşı ve bakım kayıtlarını takip etme.</p>
        </div>
        """, unsafe_allow_html=True)

    with c2:
        st.markdown("""
        <div class="kart">
        <h2>🏡 Sokak Hayvanları</h2>
        <p>Yardıma ihtiyacı olan hayvanları bildirme.</p>
        </div>
        """, unsafe_allow_html=True)

        st.write("")

        st.markdown("""
        <div class="kart">
        <h2>📊 Analiz Geçmişi</h2>
        <p>Önceki yapay zekâ analizlerini görüntüleme.</p>
        </div>
        """, unsafe_allow_html=True)


# ==========================================
# HAYVAN KAYIT
# ==========================================

elif sayfa == "Hayvan Kayıt":

    st.header("🐶 Hayvan Kayıt Sistemi")

    with st.form("hayvan_formu"):

        ad = st.text_input("Hayvanın Adı")

        tur = st.selectbox(
            "Hayvan Türü",
            ["Kedi", "Köpek", "Kuş", "Diğer"]
        )

        yas = st.number_input(
            "Yaşı",
            min_value=0,
            max_value=50,
            step=1
        )

        cinsiyet = st.selectbox(
            "Cinsiyet",
            ["Dişi", "Erkek", "Bilinmiyor"]
        )

        sahip = st.text_input("Sahibi veya Bakım Sorumlusu")

        kaydet = st.form_submit_button("🐾 Hayvanı Kaydet")

        if kaydet:

            if ad.strip() and sahip.strip():

                cursor.execute("""
                INSERT INTO hayvanlar
                (ad, tur, yas, cinsiyet, sahip)
                VALUES (?, ?, ?, ?, ?)
                """, (ad, tur, yas, cinsiyet, sahip))

                baglanti.commit()

                st.success("Hayvan başarıyla kaydedildi! ❤️")

            else:
                st.warning("Lütfen gerekli alanları doldurun.")


# ==========================================
# HAYVAN LİSTESİ
# ==========================================

elif sayfa == "Hayvan Listesi":

    st.header("🐾 Kayıtlı Hayvanlar")

    cursor.execute("SELECT * FROM hayvanlar ORDER BY id DESC")
    kayitlar = cursor.fetchall()

    if kayitlar:
        st.dataframe(kayitlar, use_container_width=True)
    else:
        st.info("Henüz kayıtlı hayvan bulunmuyor.")


# ==========================================
# YAPAY ZEKÂ İLE TANIma
# ==========================================

elif sayfa == "Yapay Zekâ ile Tanıma":

    st.header("🤖 Yapay Zekâ ile Hayvan Tanıma")

    st.write(
        "Bir kedi veya köpek fotoğrafı yükle. "
        "Yapay zekâ fotoğrafı analiz etmeye çalışsın."
    )

    foto = st.file_uploader(
        "Hayvan fotoğrafı seç",
        type=["jpg", "jpeg", "png"],
        key="ai_fotograf"
    )

    if foto:

        resim = Image.open(foto).convert("RGB")

        st.image(
            resim,
            caption="Yüklenen fotoğraf",
            use_container_width=True
        )

        if st.button("🤖 Fotoğrafı Yapay Zekâ ile Analiz Et"):

            try:

                with st.spinner("Yapay zekâ fotoğrafı inceliyor..."):

                    model = modeli_yukle()

                    sonuclar = model.predict(
                        source=resim,
                        conf=0.25,
                        verbose=False
                    )

                    sonuc = sonuclar[0]

                    bulunan_hayvanlar = []

                    for kutu in sonuc.boxes:

                        sinif_no = int(kutu.cls[0])
                        sinif_adi = model.names[sinif_no]
                        guven = float(kutu.conf[0])

                        if sinif_adi in ["cat", "dog"]:

                            tur = (
                                "Kedi" if sinif_adi == "cat"
                                else "Köpek"
                            )

                            bulunan_hayvanlar.append(
                                (tur, guven)
                            )

                    if bulunan_hayvanlar:

                        en_iyi = max(
                            bulunan_hayvanlar,
                            key=lambda x: x[1]
                        )

                        hayvan_turu = en_iyi[0]
                        guven_orani = en_iyi[1] * 100

                        st.success(
                            f"🐾 Algılanan hayvan: {hayvan_turu}"
                        )

                        st.metric(
                            "Yapay zekâ güven oranı",
                            f"%{guven_orani:.2f}"
                        )

                        st.write("### 📸 Analiz Edilen Fotoğraf")

                        isaretli_resim = sonuc.plot()
                        isaretli_resim = isaretli_resim[:, :, ::-1]

                        st.image(
                            isaretli_resim,
                            caption="Yapay zekânın algıladığı hayvan",
                            use_container_width=True
                        )

                        benzersiz_ad = str(uuid.uuid4())

                        fotograf_yolu = os.path.join(
                            FOTOGRAF_KLASORU,
                            benzersiz_ad + ".jpg"
                        )

                        analiz_yolu = os.path.join(
                            ANALIZ_KLASORU,
                            benzersiz_ad + "_analiz.jpg"
                        )

                        resim.save(fotograf_yolu)

                        Image.fromarray(
                            isaretli_resim
                        ).save(analiz_yolu)

                        tarih = datetime.now().strftime(
                            "%d.%m.%Y %H:%M"
                        )

                        cursor.execute("""
                        INSERT INTO fotograflar
                        (dosya_adi, dosya_yolu, tarih)
                        VALUES (?, ?, ?)
                        """, (
                            foto.name,
                            fotograf_yolu,
                            tarih
                        ))

                        fotograf_id = cursor.lastrowid

                        cursor.execute("""
                        INSERT INTO analizler
                        (fotograf_id, hayvan_turu,
                         guven_orani, analiz_tarihi, sonuc)
                        VALUES (?, ?, ?, ?, ?)
                        """, (
                            fotograf_id,
                            hayvan_turu,
                            guven_orani,
                            tarih,
                            "Başarılı"
                        ))

                        baglanti.commit()

                        st.success(
                            "Fotoğraf ve analiz sonucu veritabanına kaydedildi! ❤️"
                        )

                    else:

                        st.warning(
                            "Fotoğrafta belirgin bir kedi veya köpek "
                            "algılanamadı. Daha net bir fotoğraf deneyin."
                        )

            except Exception as hata:

                st.error(
                    f"Analiz sırasında hata oluştu: {hata}"
                )

    st.divider()

    st.info(
        "Bu model kedi ve köpek algılamaya yönelik genel bir "
        "nesne tanıma modelidir. Hastalık teşhisi yapmaz."
    )


# ==========================================
# ANALİZ GEÇMİŞİ
# ==========================================

elif sayfa == "Analiz Geçmişi":

    st.header("📊 Yapay Zekâ Analiz Geçmişi")

    cursor.execute("""
    SELECT
        analizler.id,
        analizler.hayvan_turu,
        analizler.guven_orani,
        analizler.analiz_tarihi,
        fotograflar.dosya_yolu
    FROM analizler
    LEFT JOIN fotograflar
    ON analizler.fotograf_id = fotograflar.id
    ORDER BY analizler.id DESC
    """)

    gecmis = cursor.fetchall()

    if gecmis:

        for kayit in gecmis:

            st.subheader(
                f"🐾 Analiz #{kayit[0]} - {kayit[1]}"
            )

            col1, col2 = st.columns(2)

            with col1:

                if kayit[4] and os.path.exists(kayit[4]):

                    st.image(
                        kayit[4],
                        width=250
                    )

            with col2:

                st.metric(
                    "Güven Oranı",
                    f"%{kayit[2]:.2f}"
                )

                st.write(
                    "📅 Tarih:", kayit[3]
                )

            st.divider()

    else:

        st.info("Henüz yapay zekâ analizi yapılmamış.")


# ==========================================
# SAĞLIK ANALİZİ
# ==========================================

elif sayfa == "Sağlık Analizi":

    st.header("🩺 Sağlık Belirtileri Analizi")

    belirtiler = st.multiselect(
        "Hayvanın belirtilerini seçin",
        [
            "İştahsızlık",
            "Halsizlik",
            "Kusma",
            "İshal",
            "Kaşıntı",
            "Öksürük",
            "Nefes almada zorluk"
        ]
    )

    if st.button("Belirtileri Değerlendir"):

        if belirtiler:

            st.warning(
                "Belirtiler kaydedildi. Bu sistem teşhis koymaz. "
                "Veteriner hekim değerlendirmesi gereklidir."
            )

            if "Nefes almada zorluk" in belirtiler:

                st.error(
                    "Acil veteriner desteği alın."
                )

        else:

            st.info("Lütfen belirti seçin.")


# ==========================================
# AŞI VE BAKIM TAKİBİ
# ==========================================

elif sayfa == "Aşı ve Bakım Takibi":

    st.header("💉 Aşı ve Bakım Takibi")

    with st.form("asi_formu"):

        hayvan = st.text_input("Hayvanın adı")
        asi_adi = st.text_input("Aşı adı")
        tarih = st.date_input("Aşı tarihi")

        kaydet = st.form_submit_button("Aşı Kaydet")

        if kaydet:

            if hayvan.strip() and asi_adi.strip():

                cursor.execute("""
                INSERT INTO asilar
                (hayvan, asi_adi, tarih)
                VALUES (?, ?, ?)
                """, (hayvan, asi_adi, str(tarih)))

                baglanti.commit()

                st.success("Aşı kaydı başarıyla oluşturuldu!")

            else:

                st.warning("Lütfen bütün alanları doldurun.")

    st.subheader("Kayıtlı Aşılar")

    cursor.execute("SELECT * FROM asilar ORDER BY id DESC")
    asi_kayitlari = cursor.fetchall()

    if asi_kayitlari:
        st.dataframe(asi_kayitlari, use_container_width=True)
    else:
        st.info("Henüz aşı kaydı yok.")


# ==========================================
# BESLENME ASİSTANI
# ==========================================

elif sayfa == "Beslenme Asistanı":

    st.header("🍖 Beslenme Asistanı")

    tur = st.selectbox(
        "Hayvan türü",
        ["Kedi", "Köpek"]
    )

    yas = st.number_input(
        "Hayvanın yaşı",
        min_value=0,
        max_value=40,
        step=1
    )

    if st.button("Bilgi Göster"):

        st.info(
            f"Seçilen hayvan: {tur} | Yaş: {yas}"
        )

        st.write(
            "Beslenme programı hazırlanırken hayvanın kilosu, "
            "sağlık durumu ve özel ihtiyaçları da değerlendirilmelidir."
        )


# ==========================================
# SOKAK HAYVANLARINA YARDIM
# ==========================================

elif sayfa == "Sokak Hayvanlarına Yardım":

    st.header("🏡 Sokak Hayvanlarına Yardım")

    with st.form("yardim_formu"):

        tur = st.selectbox(
            "Hayvan türü",
            ["Kedi", "Köpek", "Diğer"]
        )

        konum = st.text_input("Bulunduğu konum")

        aciklama = st.text_area(
            "Yardım ihtiyacını açıklayın"
        )

        gonder = st.form_submit_button("Yardım Bildir")

        if gonder:

            if konum.strip() and aciklama.strip():

                cursor.execute("""
                INSERT INTO yardimlar
                (tur, konum, aciklama)
                VALUES (?, ?, ?)
                """, (tur, konum, aciklama))

                baglanti.commit()

                st.success("Yardım bildirimi kaydedildi! ❤️")

            else:

                st.warning(
                    "Konum ve açıklama girmeniz gerekiyor."
                )


# ==========================================
# RAPORLAR
# ==========================================

elif sayfa == "Raporlar":

    st.header("📊 PatiAI Rapor Merkezi")

    cursor.execute("SELECT COUNT(*) FROM hayvanlar")
    toplam_hayvan = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM yardimlar")
    toplam_yardim = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM asilar")
    toplam_asi = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM fotograflar")
    toplam_fotograf = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM analizler")
    toplam_analiz = cursor.fetchone()[0]

    col1, col2, col3 = st.columns(3)

    col1.metric("Toplam Hayvan", toplam_hayvan)
    col2.metric("Yardım Bildirimi", toplam_yardim)
    col3.metric("Aşı Kaydı", toplam_asi)

    col4, col5 = st.columns(2)

    col4.metric("Fotoğraf", toplam_fotograf)
    col5.metric("Yapay Zekâ Analizi", toplam_analiz)


# ==========================================
# VERİTABANI BAĞLANTISI
# ==========================================

baglanti.close()