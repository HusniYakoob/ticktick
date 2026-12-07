<?php
namespace App\Controllers\Admin;
use App\Controllers\BaseController;
use App\Models\BrandModel;
use App\Models\ProductModel;
use App\Models\ProductImageModel;
class ProductsController extends BaseController {
    private ProductModel $pm;
    private ProductImageModel $pim;
    private BrandModel $bm;
    public function __construct() {
        $this->pm  = new ProductModel();
        $this->pim = new ProductImageModel();
        $this->bm  = new BrandModel();
    }
    public function index(): string {
        return view('admin/products/index', ['title'=>'Products','products'=>$this->pm->getAllWithBrand()]);
    }
    public function create(): string {
        return view('admin/products/form', ['title'=>'Add Product','product'=>null,'images'=>[],'brands'=>$this->bm->orderBy('name')->findAll(),'errors'=>[]]);
    }
    public function store() {
        $rules = ['brand_id'=>'required|integer','name'=>'required|max_length[200]','model'=>'required|max_length[150]'];
        if (!$this->validate($rules)) return redirect()->back()->withInput()->with('errors',$this->validator->getErrors());
        $name = $this->request->getPost('name');
        $pid  = $this->pm->insert([
            'brand_id'=>$this->request->getPost('brand_id'),
            'name'=>$name,'slug'=>$this->pm->generateSlug($name),
            'model'=>$this->request->getPost('model'),
            'description'=>$this->request->getPost('description'),
            'is_featured'=>$this->request->getPost('is_featured')?1:0,
            'sort_order'=>(int)$this->request->getPost('sort_order'),
        ]);
        $this->handleImages((int)$pid);
        return redirect()->to(base_url('admin/products'))->with('success','Product created.');
    }
    public function edit(int $id): string {
        $product = $this->pm->find($id);
        if (!$product) return redirect()->to(base_url('admin/products'))->with('error','Not found.');
        return view('admin/products/form', [
            'title'=>'Edit Product','product'=>$product,
            'images'=>$this->pm->getProductImages($id),
            'brands'=>$this->bm->orderBy('name')->findAll(),'errors'=>[],
        ]);
    }
    public function update(int $id) {
        $product = $this->pm->find($id);
        if (!$product) return redirect()->to(base_url('admin/products'))->with('error','Not found.');
        $rules = ['brand_id'=>'required|integer','name'=>'required|max_length[200]','model'=>'required|max_length[150]'];
        if (!$this->validate($rules)) return redirect()->back()->withInput()->with('errors',$this->validator->getErrors());
        $name = $this->request->getPost('name');
        $this->pm->update($id, [
            'brand_id'=>$this->request->getPost('brand_id'),
            'name'=>$name,'slug'=>$this->pm->generateSlug($name,$id),
            'model'=>$this->request->getPost('model'),
            'description'=>$this->request->getPost('description'),
            'is_featured'=>$this->request->getPost('is_featured')?1:0,
            'sort_order'=>(int)$this->request->getPost('sort_order'),
        ]);
        $this->handleImages($id);
        return redirect()->to(base_url('admin/products'))->with('success','Product updated.');
    }
    public function delete(int $id) {
        $images = $this->pm->getProductImages($id);
        foreach ($images as $img) {
            $p = FCPATH.'uploads/'.$img['image_path'];
            if (file_exists($p)) unlink($p);
        }
        $this->pm->delete($id);
        return redirect()->to(base_url('admin/products'))->with('success','Product deleted.');
    }
    public function deleteImage(int $imageId) {
        $this->pim->deleteImageFile($imageId);
        return redirect()->back()->with('success','Image removed.');
    }
    private function handleImages(int $productId): void {
        $files = $this->request->getFileMultiple('images');
        if (!$files) return;
        $dir = FCPATH.'uploads/products/';
        if (!is_dir($dir)) mkdir($dir, 0755, true);
        $first = true;
        foreach ($files as $file) {
            if (!$file || !$file->isValid() || $file->hasMoved()) continue;
            $name = $file->getRandomName();
            $file->move($dir, $name);
            $existing = $this->pim->where('product_id',$productId)->countAllResults();
            $this->pim->insert([
                'product_id'=>$productId,
                'image_path'=>'products/'.$name,
                'is_primary'=>($existing === 0 && $first) ? 1 : 0,
                'sort_order'=>$existing,
            ]);
            $first = false;
        }
    }
}
