import random
import tkinter as tk
from tkinter import messagebox

N = 8
TAM_CASILLA = 60
TAM_TABLERO = N * TAM_CASILLA
PAREJAS_MAXIMAS = N * (N - 1) // 2  # 28 parejas


def contar_ataques(reinas):
    """Cuenta cuántas parejas de reinas se atacan entre sí."""
    reinas = list(reinas)
    ataques = 0
    for i in range(len(reinas)):
        fila1, col1 = reinas[i]
        for j in range(i + 1, len(reinas)):
            fila2, col2 = reinas[j]
            misma_fila = fila1 == fila2
            misma_columna = col1 == col2
            misma_diagonal = abs(fila1 - fila2) == abs(col1 - col2)
            if misma_fila or misma_columna or misma_diagonal:
                ataques += 1
    return ataques


def fitness(individuo):
    """Representa una reina por fila; el fitness máximo posible es 28."""
    ataques = 0
    for fila1 in range(N):
        for fila2 in range(fila1 + 1, N):
            misma_columna = individuo[fila1] == individuo[fila2]
            misma_diagonal = abs(individuo[fila1] - individuo[fila2]) == fila2 - fila1
            if misma_columna or misma_diagonal:
                ataques += 1
    return PAREJAS_MAXIMAS - ataques


def seleccionar_por_torneo(poblacion, puntuaciones, tam_torneo=3):
    """Escoge el mejor individuo entre varios candidatos aleatorios."""
    indices = random.sample(range(len(poblacion)), min(tam_torneo, len(poblacion)))
    ganador = max(indices, key=lambda i: puntuaciones[i])
    return poblacion[ganador][:]


def cruzar(padre1, padre2):
    """Cruce de un punto entre dos individuos."""
    corte = random.randint(1, N - 1)
    hijo1 = padre1[:corte] + padre2[corte:]
    hijo2 = padre2[:corte] + padre1[corte:]
    return hijo1, hijo2


def mutar(individuo, prob_mutacion):
    """Con cierta probabilidad cambia la columna de una reina."""
    hijo = individuo[:]
    for fila in range(N):
        if random.random() < prob_mutacion:
            opciones = [c for c in range(N) if c != hijo[fila]]
            hijo[fila] = random.choice(opciones)
    return hijo


def algoritmo_genetico(tam_poblacion, generaciones, prob_mutacion):
    """Devuelve el mejor tablero encontrado, su fitness y la generación."""
    poblacion = [[random.randrange(N) for _ in range(N)]
                 for _ in range(tam_poblacion)]
    mejor_global = None
    mejor_puntuacion = -1

    for generacion in range(generaciones + 1):
        puntuaciones = [fitness(ind) for ind in poblacion]
        indice_mejor = max(range(len(poblacion)), key=lambda i: puntuaciones[i])
        mejor_actual = poblacion[indice_mejor][:]
        puntuacion_actual = puntuaciones[indice_mejor]

        if puntuacion_actual > mejor_puntuacion:
            mejor_global = mejor_actual
            mejor_puntuacion = puntuacion_actual

        if mejor_puntuacion == PAREJAS_MAXIMAS:
            return mejor_global, mejor_puntuacion, generacion
        if generacion == generaciones:
            break

        # Elitismo: se conserva el mejor individuo de la generación.
        nueva_poblacion = [mejor_actual]
        while len(nueva_poblacion) < tam_poblacion:
            padre1 = seleccionar_por_torneo(poblacion, puntuaciones)
            padre2 = seleccionar_por_torneo(poblacion, puntuaciones)
            hijo1, hijo2 = cruzar(padre1, padre2)
            nueva_poblacion.append(mutar(hijo1, prob_mutacion))
            if len(nueva_poblacion) < tam_poblacion:
                nueva_poblacion.append(mutar(hijo2, prob_mutacion))
        poblacion = nueva_poblacion

    return mejor_global, mejor_puntuacion, generaciones


class AplicacionReinas:
    def __init__(self, raiz):
        self.raiz = raiz
        self.raiz.title("Problema de las 8 reinas")
        self.raiz.resizable(False, False)
        self.reinas = set()

        titulo = tk.Label(
            raiz,
            text="PROBLEMA DE LAS 8 REINAS",
            font=("Arial", 16, "bold")
        )
        titulo.pack(pady=(10, 4))

        instrucciones = tk.Label(
            raiz,
            text="Haz clic en una casilla para colocar una reina o quitarla.",
            font=("Arial", 10)
        )
        instrucciones.pack(pady=(0, 8))

        self.tablero = tk.Canvas(
            raiz, width=TAM_TABLERO, height=TAM_TABLERO,
            highlightthickness=2, highlightbackground="#333333"
        )
        self.tablero.pack(padx=12, pady=4)
        self.tablero.bind("<Button-1>", self.clic_tablero)

        controles = tk.Frame(raiz)
        controles.pack(pady=8)

        tk.Label(controles, text="Población:").grid(row=0, column=0, padx=4, pady=3)
        self.entrada_poblacion = tk.Spinbox(
            controles, from_=10, to=500, increment=10, width=7
        )
        self.entrada_poblacion.delete(0, "end")
        self.entrada_poblacion.insert(0, "150")
        self.entrada_poblacion.grid(row=0, column=1, padx=4, pady=3)

        tk.Label(controles, text="Generaciones:").grid(row=0, column=2, padx=4, pady=3)
        self.entrada_generaciones = tk.Spinbox(
            controles, from_=10, to=5000, increment=50, width=7
        )
        self.entrada_generaciones.delete(0, "end")
        self.entrada_generaciones.insert(0, "1000")
        self.entrada_generaciones.grid(row=0, column=3, padx=4, pady=3)

        tk.Label(controles, text="Prob. de mutación (0–1):").grid(
            row=1, column=0, columnspan=2, padx=4, pady=3, sticky="e"
        )
        self.entrada_mutacion = tk.Entry(controles, width=9)
        self.entrada_mutacion.insert(0, "0.12")
        self.entrada_mutacion.grid(row=1, column=2, padx=4, pady=3, sticky="w")

        botones = tk.Frame(raiz)
        botones.pack(pady=5)
        tk.Button(botones, text="Evaluar tablero", command=self.evaluar_tablero).grid(
            row=0, column=0, padx=4
        )
        tk.Button(botones, text="Resolver con algoritmo genético", command=self.resolver).grid(
            row=0, column=1, padx=4
        )
        tk.Button(botones, text="Limpiar", command=self.limpiar).grid(
            row=0, column=2, padx=4
        )

        self.estado = tk.StringVar(
            value="Coloca 8 reinas y pulsa «Evaluar tablero», o prueba el algoritmo genético."
        )
        tk.Label(
            raiz, textvariable=self.estado, wraplength=500,
            justify="center", font=("Arial", 10), padx=10, pady=8
        ).pack()

        nota = tk.Label(
            raiz,
            text="Fitness del algoritmo: 28 significa que ninguna pareja de reinas se ataca.",
            font=("Arial", 9, "italic")
        )
        nota.pack(pady=(0, 10))

        self.dibujar_tablero()

    def dibujar_tablero(self):
        self.tablero.delete("all")
        colores = ("#F0D9B5", "#B58863")
        for fila in range(N):
            for col in range(N):
                x1 = col * TAM_CASILLA
                y1 = fila * TAM_CASILLA
                x2 = x1 + TAM_CASILLA
                y2 = y1 + TAM_CASILLA
                color = colores[(fila + col) % 2]
                self.tablero.create_rectangle(
                    x1, y1, x2, y2, fill=color, outline=color
                )
                if (fila, col) in self.reinas:
                    centro_x = x1 + TAM_CASILLA // 2
                    centro_y = y1 + TAM_CASILLA // 2
                    radio = 21
                    self.tablero.create_oval(
                        centro_x - radio, centro_y - radio,
                        centro_x + radio, centro_y + radio,
                        fill="#FFF8E7", outline="#222222", width=2
                    )
                    self.tablero.create_text(
                        centro_x, centro_y, text="Q",
                        font=("Arial", 20, "bold"), fill="#222222"
                    )

    def clic_tablero(self, evento):
        col = evento.x // TAM_CASILLA
        fila = evento.y // TAM_CASILLA
        if not (0 <= fila < N and 0 <= col < N):
            return
        casilla = (fila, col)
        if casilla in self.reinas:
            self.reinas.remove(casilla)
        else:
            self.reinas.add(casilla)
        self.dibujar_tablero()
        self.estado.set(f"Reinas colocadas: {len(self.reinas)}. Pulsa «Evaluar tablero» para revisar.")

    def evaluar_tablero(self):
        cantidad = len(self.reinas)
        ataques = contar_ataques(self.reinas)
        parejas = cantidad * (cantidad - 1) // 2
        parejas_seguras = parejas - ataques

        if cantidad == N and ataques == 0:
            self.estado.set(
                "¡SOLUCIÓN CORRECTA! Hay 8 reinas y ninguna pareja se ataca. "
                "¡Bien hecho!"
            )
        else:
            self.estado.set(
                f"Reinas: {cantidad}/8 | Parejas que se atacan: {ataques} | "
                f"Parejas que no se atacan: {parejas_seguras}. "
                "Para resolverlo, coloca exactamente 8 reinas y consigue 0 ataques."
            )

    def resolver(self):
        try:
            poblacion = int(self.entrada_poblacion.get())
            generaciones = int(self.entrada_generaciones.get())
            prob_mutacion = float(self.entrada_mutacion.get())
            if not 10 <= poblacion <= 500:
                raise ValueError("La población debe estar entre 10 y 500.")
            if not 10 <= generaciones <= 5000:
                raise ValueError("Las generaciones deben estar entre 10 y 5000.")
            if not 0 <= prob_mutacion <= 1:
                raise ValueError("La probabilidad de mutación debe estar entre 0 y 1.")
        except ValueError as error:
            messagebox.showerror("Parámetros no válidos", str(error))
            return

        self.estado.set("Buscando una solución con el algoritmo genético...")
        self.raiz.update_idletasks()

        mejor, puntuacion, generacion = algoritmo_genetico(
            poblacion, generaciones, prob_mutacion
        )
        self.reinas = {(fila, columna) for fila, columna in enumerate(mejor)}
        self.dibujar_tablero()

        if puntuacion == PAREJAS_MAXIMAS:
            self.estado.set(
                f"¡Solución encontrada! Generación: {generacion} | "
                f"Fitness: {puntuacion}/28. Ninguna reina se ataca."
            )
        else:
            self.estado.set(
                f"No se encontró una solución perfecta en {generaciones} generaciones. "
                f"Mejor fitness: {puntuacion}/28. Prueba de nuevo o aumenta la población "
                "o las generaciones."
            )

    def limpiar(self):
        self.reinas.clear()
        self.dibujar_tablero()
        self.estado.set("Tablero limpio. Haz clic en las casillas para colocar reinas.")


if __name__ == "__main__":
    ventana = tk.Tk()
    app = AplicacionReinas(ventana)
    ventana.mainloop()
