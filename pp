<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Interactive 3D Web Experience</title>
    <!-- Tailwind CSS for modern interface typography -->
    <script src="https://tailwindcss.com"></script>
    <!-- Three.js Library for rendering the 3D canvas scene -->
    <script src="https://cloudflare.com"></script>
    <style>
        body { margin: 0; overflow-hidden: select-none; }
        #canvas-container { position: absolute; top: 0; left: 0; width: 100%; height: 100%; z-index: 1; }
        .ui-layer { position: relative; z-index: 10; pointer-events: none; }
        .interactive { pointer-events: auto; }
    </style>
</head>
<body class="bg-slate-950 text-white font-sans">

    <!-- 1. THE 3D CANVAS BACKGROUND CONTAINER -->
    <div id="canvas-container"></div>

    <!-- 2. THE FLOATING USER INTERFACE OVERLAY -->
    <main class="ui-layer min-h-screen flex flex-col justify-between p-8 md:p-16">
        <!-- Header -->
        <header class="flex justify-between items-center">
            <div class="text-2xl font-black tracking-wider text-indigo-400 interactive cursor-pointer">NEXUS.3D</div>
            <nav class="hidden md:flex gap-8 text-sm font-medium text-slate-400">
                <a href="#" class="hover:text-white transition interactive">Showcase</a>
                <a href="#" class="hover:text-white transition interactive">Technology</a>
                <a href="#" class="hover:text-white transition interactive">Contact</a>
            </nav>
        </header>

        <!-- Center Interactive Content Box -->
        <div class="max-w-2xl my-auto">
            <h1 class="text-5xl md:text-7xl font-extrabold tracking-tight leading-none bg-clip-text text-transparent bg-gradient-to-r from-white via-slate-200 to-slate-500">
                The Next Dimension of Web.
            </h1>
            <p class="mt-6 text-lg text-slate-400 max-w-lg leading-relaxed">
                Move your mouse across the desktop viewport screen to warp and interact with the generative 3D energy sphere engine built live in real time.
            </p>
            <div class="mt-8 flex gap-4">
                <button class="interactive bg-white text-slate-950 font-bold px-8 py-4 rounded-full shadow-lg hover:bg-indigo-100 transition">
                    Enter Metaverse
                </button>
                <button class="interactive border border-slate-700 hover:border-white text-white font-semibold px-8 py-4 rounded-full transition">
                    Read Documentation
                </button>
            </div>
        </div>

        <!-- Footer Coordinates data display -->
        <footer class="flex justify-between items-center text-xs text-slate-600 font-mono">
            <div>ENGINE: THREE.JS R128</div>
            <div id="mouse-coords">MOUSE: X: 0.00 | Y: 0.00</div>
        </footer>
    </main>

    <!-- 3. THE 3D GENERATIVE RENDERING SCRIPT -->
    <script>
        // Set up the scene, camera, and renderer parameters
        const container = document.getElementById('canvas-container');
        const scene = new THREE.Scene();
        
        // Add deep spatial cosmic space fog
        scene.fog = new THREE.FogExp2(0x020617, 0.015);

        const camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
        camera.position.z = 250;

        const renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
        renderer.setSize(window.innerWidth, window.innerHeight);
        renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
        container.appendChild(renderer.domElement);

        // Create a 3D Particle Cloud Architecture
        const particleCount = 1500;
        const geometry = new THREE.BufferGeometry();
        const positions = new Float32Array(particleCount * 3);

        // Distribute vertex coordinates uniformly over a global sphere shape orientation
        for (let i = 0; i < particleCount * 3; i += 3) {
            const u = Math.random();
            const v = Math.random();
            const theta = u * 2.0 * Math.PI;
            const phi = Math.acos(2.0 * v - 1.0);
            const r = 110 + (Math.random() * 15); // Radius thickness variance

            positions[i] = r * Math.sin(phi) * Math.cos(theta);
            positions[i + 1] = r * Math.sin(phi) * Math.sin(theta);
            positions[i + 2] = r * Math.cos(phi);
        }

        geometry.setAttribute('position', new THREE.BufferAttribute(positions, 3));

        // Create glowing vertex points texture map stylization
        const material = new THREE.PointsMaterial({
            size: 2.5,
            color: 0x6366f1, // Indigo theme accent illumination color
            transparent: true,
            opacity: 0.85,
            blending: THREE.AdditiveBlending
        });

        const particleSystem = new THREE.Points(geometry, material);
        scene.add(particleSystem);

        // Interactive Tracking Vectors
        let mouseX = 0;
        let mouseY = 0;
        let targetX = 0;
        let targetY = 0;

        const windowHalfX = window.innerWidth / 2;
        const windowHalfY = window.innerHeight / 2;
        const coordDisplay = document.getElementById('mouse-coords');

        // Capture Pointer Movement Coordinates
        document.addEventListener('mousemove', (event) => {
            mouseX = (event.clientX - windowHalfX);
            mouseY = (event.clientY - windowHalfY);
            
            coordDisplay.innerHTML = `MOUSE: X: ${(mouseX/100).toFixed(2)} | Y: ${(mouseY/100).toFixed(2)}`;
        });

        // Responsive Resizing Viewport recalculations
        window.addEventListener('resize', () => {
            camera.aspect = window.innerWidth / window.innerHeight;
            camera.updateProjectionMatrix();
            renderer.setSize(window.innerWidth, window.innerHeight);
        });

        // Recursive Animation Frame Loop
        const animate = () => {
            requestAnimationFrame(animate);

            // Natural passive structural rotation speeds
            particleSystem.rotation.y += 0.002;
            particleSystem.rotation.x += 0.001;

            // Apply fluid interactive organic damping delay offsets
            targetX = mouseX * .05;
            targetY = mouseY * .05;

            particleSystem.rotation.y += (targetX - particleSystem.rotation.y) * 0.05;
            particleSystem.rotation.x += (targetY - particleSystem.rotation.x) * 0.05;

            renderer.render(scene, camera);
        };

        animate();
    </script>
</body>
</html>
