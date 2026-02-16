from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field

# Importaciones de tus módulos locales
from tars.core import hablar_tars
from tars.memory import extraer_nombre

app = FastAPI(
    title="TARS - Tactical Adaptive Robotic System",
    description="Interfaz de IA personalizada para el Comandante Antonio",
    version="2.0"
)

# --- CONFIGURACIÓN DE SEGURIDAD (CORS) ---
# Vital para que Flutter y la web puedan conectarse
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"], 
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

class EntradaTARS(BaseModel):
    mensaje: str = Field(...,
                         example="TARS, reporte de situación.")
    humor: int = Field(default=70,
                       ge=0,
                       le=100)
    honestidad: int = Field(default=100,
                            ge=0, 
                            le=100)

@app.get("/")
def root():
    return {
        "sistema": "TARS",
        "estado": "Operativo",
        "comandante": "Antonio",
        "motor": "Groq Llama-3 70B"
    }

@app.get("/hablar")
def prueba_rapida(mensaje: str, 
                  humor: int = 70, honestidad: int = 100):
    """Para probar directamente en el navegador"""
    respuesta = hablar_tars(mensaje, humor, honestidad)
    return {"respuesta_tars": respuesta}

@app.post("/hablar")
async def hablar_principal(data: EntradaTARS):
    """Ruta oficial para la App de Flutter"""
    try:
        nombre_detectado = extraer_nombre(data.mensaje) or "Antonio"
        
        respuesta = hablar_tars(
            mensaje=data.mensaje,
            humor=data.humor,
            honestidad=data.honestidad
        )

        return {
            "status": "success",
            "respuesta_tars": respuesta,
            "metadata": {
                "interlocutor": nombre_detectado,
                "humor_nivel": f"{data.humor}%"
            }
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e)) from e