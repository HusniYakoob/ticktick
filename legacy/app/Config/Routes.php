<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */

// --- PUBLIC ROUTES ---
$routes->get('/', 'HomeController::index');
$routes->get('about', 'HomeController::about');
$routes->get('contact', 'HomeController::contact');
$routes->post('contact/send', 'HomeController::sendContact');
$routes->get('search/live', 'SearchController::live');
$routes->get('brands', 'BrandController::index');
$routes->get('brands/(:segment)', 'BrandController::show/$1');
$routes->get('products', 'ProductController::index');
$routes->get('products/(:segment)', 'ProductController::show/$1');

// Admin auth
$routes->get('admin/login',  'Admin\AuthController::login');
$routes->post('admin/login', 'Admin\AuthController::doLogin');
$routes->get('admin/logout', 'Admin\AuthController::logout');
$routes->get('admin',  'App\Controllers\Admin\DashboardController::index',['filter' => 'AdminAuth']);

// Admin protected group
$routes->group('admin', ['namespace' => 'App\Controllers\Admin', 'filter' => 'AdminAuth'], function($routes) {
    // This handles both /admin and /admin/dashboard
    $routes->get('/',          'DashboardController::index');
    $routes->get('dashboard',  'DashboardController::index');
    

    // Brands
    $routes->get('brands',               'BrandsController::index');
    $routes->get('brands/create',        'BrandsController::create');
    $routes->post('brands/store',        'BrandsController::store');
    $routes->get('brands/edit/(:num)',   'BrandsController::edit/$1');
    $routes->post('brands/update/(:num)','BrandsController::update/$1');
    $routes->post('brands/delete/(:num)','BrandsController::delete/$1');

    // Products
    $routes->get('products',                    'ProductsController::index');
    $routes->get('products/create',             'ProductsController::create');
    $routes->post('products/store',             'ProductsController::store');
    $routes->get('products/edit/(:num)',        'ProductsController::edit/$1');
    $routes->post('products/update/(:num)',     'ProductsController::update/$1');
    $routes->post('products/delete/(:num)',     'ProductsController::delete/$1');
    $routes->post('products/delete-image/(:num)','ProductsController::deleteImage/$1');

    // Users
    $routes->get('users',                'UsersController::index');
    $routes->get('users/create',         'UsersController::create');
    $routes->post('users/store',         'UsersController::store');
    $routes->get('users/edit/(:num)',    'UsersController::edit/$1');
    $routes->post('users/update/(:num)', 'UsersController::update/$1');
    $routes->post('users/delete/(:num)', 'UsersController::delete/$1');
});

// --- ERROR HANDLING ---
$routes->set404Override('App\Controllers\HomeController::notFound');