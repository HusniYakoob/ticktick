<?php
namespace App\Controllers\Admin;
use App\Controllers\BaseController;
use App\Models\BrandModel;
use App\Models\ProductModel;
use App\Models\UserModel;
class DashboardController extends BaseController {
    public function index(): string {
        $data = [
            'title'          => 'Dashboard — Tick Tick Admin',
            'total_brands'   => (new BrandModel())->countAll(),
            'total_products' => (new ProductModel())->countAll(),
            'total_users'    => (new UserModel())->countAll(),
        ];
        return view('admin/dashboard', $data);
    }
}
