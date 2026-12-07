<?php
namespace App\Controllers;
use App\Models\BrandModel;
use App\Models\ProductModel;

class BrandController extends BaseController {

    public function index(): string {
        $data = array_merge($this->globalData, [
            'title'  => 'All Brands — Tick Tick', 
            'brands' => (new BrandModel())->getAllBrandsWithCount()
        ]);
        
        return view('layouts/main', ['content' => view('brands/index', $data), 'pageData' => $data]);
    }

    public function show(string $slug): string {
        $brand = (new BrandModel())->where('slug',$slug)->first();
        
        if (!$brand) throw new \CodeIgniter\Exceptions\PageNotFoundException();
        
        $data = array_merge($this->globalData, [
            'title'    => $brand['name'].' Collection — Tick Tick',
            'brand'    => $brand,
            'products' => (new ProductModel())->getProductsByBrand((int)$brand['id']),
        ]);

        return view('layouts/main', ['content' => view('brands/show', $data), 'pageData' => $data]);
    }
}