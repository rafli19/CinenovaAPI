<?php
namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class Cors
{
    protected $allowedOrigins = [
        'http://localhost:5173',
        'https://app.rafvoid.my.id',
    ];

    public function handle(Request $request, Closure $next): Response
    {
        // Ambil origin dari request
        $origin = $request->header('Origin');
        
        // Cek apakah origin diizinkan
        $isAllowed = in_array($origin, $this->allowedOrigins);
        $allowedOrigin = $isAllowed ? $origin : null;

        // Handle preflight OPTIONS request
        if ($request->isMethod('OPTIONS')) {
            return response()->json([], 204, [
                'Access-Control-Allow-Origin' => $allowedOrigin ?? '*',
                'Access-Control-Allow-Methods' => 'GET, POST, PUT, DELETE, PATCH, OPTIONS',
                'Access-Control-Allow-Headers' => 'Content-Type, Authorization, X-Requested-With, Accept, Origin, X-CSRF-TOKEN',
                'Access-Control-Allow-Credentials' => 'true',
                'Access-Control-Max-Age' => '86400',
            ]);
        }

        // Lanjutkan ke request berikutnya
        $response = $next($request);

        // Tambahkan CORS headers ke response
        if ($allowedOrigin) {
            $response->headers->set('Access-Control-Allow-Origin', $allowedOrigin);
            $response->headers->set('Access-Control-Allow-Credentials', 'true');
        }
        
        $response->headers->set('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, PATCH, OPTIONS');
        $response->headers->set('Access-Control-Allow-Headers', 'Content-Type, Authorization, X-Requested-With, Accept, Origin, X-CSRF-TOKEN');
        $response->headers->set('Access-Control-Expose-Headers', 'Authorization');

        return $response;
    }
}