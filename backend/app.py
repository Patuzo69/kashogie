from flask import Flask
from extensions import db, migrate, socketio

def create_app():
    app = Flask(__name__, static_folder='../frontend/out', template_folder='templates')
    app.config.from_prefixed_env()
    db.init_app(app)
    migrate.init_app(app, db)
    socketio.init_app(app, cors_allowed_origins='*')

    @app.route('/')
    def index():
        return 'Kashogie backend running'

    return app

if __name__ == '__main__':
    app = create_app()
    socketio.run(app, host='0.0.0.0', port=8000)
