<?php

return [
    'url' => env('CLOUDINARY_URL'),
    'cloud_name' => env('CLOUDINARY_CLOUD_NAME'),
    'api_key' => env('CLOUDINARY_API_KEY'),
    'api_secret' => env('CLOUDINARY_API_SECRET'),
    
    // Assets account
    'assets' => [
        'url' => env('CLOUDINARY_ASSETS_URL'),
        'cloud_name' => env('CLOUDINARY_ASSETS_CLOUD_NAME'),
        'api_key' => env('CLOUDINARY_ASSETS_API_KEY'),
        'api_secret' => env('CLOUDINARY_ASSETS_API_SECRET'),
    ],
];
