import json
from PyQt5.QtWidgets import QApplication, QLineEdit, QPushButton,QMessageBox, QFormLayout,QWidget
import sys 

class ekran(QWidget):
    def __init__(self):
        super().__init__()

        self.setWindowTitle("Yangi film qo'shish")
        self.resize(450,350)

        self.title_input = QLineEdit()
        self.director_input = QLineEdit()
        self.year_input = QLineEdit()
        self.genre_input = QLineEdit()

        self.add_button = QPushButton("Qo'shish")
        self.add_button.clicked.connect(self.valid)

        layout = QFormLayout()
        layout.addRow("Film nomi:", self.title_input)
        layout.addRow("Rejissor:", self.director_input)
        layout.addRow("Yili:", self.year_input)
        layout.addRow("Janr:", self.genre_input)
        layout.addRow(self.add_button)

        self.setLayout(layout)

    def valid(self):
        if len(self.title_input.text()) == 0 or len(self.director_input.text()) == 0 or len(self.genre_input.text()) == 0 :
            QMessageBox.warning(self,"error", "Iltimos, barcha ma'lumotlarni to'ldiring!")
            return None
        
        if self.year_input.text().isdigit() == False:
            QMessageBox.warning(self,"error", "Yil raqam bo'lishi kerak!")
            return None
        
        film = {
          "title": self.title_input.text(),
          "director": self.director_input.text(),
          "year": int(self.year_input.text()),
          "genre": self.genre_input.text()
        }

        try:
            with open("film.json", "r",encoding="utf-8") as file:
                kino = json.load(file)
        except:
            kino = []
        with open("film.json","w",encoding="utf-8") as f:
            kino.append(film)
            json.dump(kino,f, indent=4)
        QMessageBox.information(self, "Muvaffaqiyatli", "Film muvaffaqiyatli qo'shildi!")

app = QApplication(sys.argv)
window = ekran()
window.show()
app.exit(app.exec_())