<?php
namespace App\Controllers\Admin;
use App\Controllers\BaseController;
use App\Models\BrandModel;
class BrandsController extends BaseController {
    private BrandModel $bm;
    public function __construct() { $this->bm = new BrandModel(); }

    public function index(): string {
        return view('admin/brands/index', ['title'=>'Brands','brands'=>$this->bm->orderBy('sort_order','ASC')->findAll()]);
    }
    public function create(): string {
        return view('admin/brands/form', ['title'=>'Add Brand','brand'=>null,'errors'=>[]]);
    }
    public function store() {
        $rules = ['name'=>'required|max_length[150]'];
        if (!$this->validate($rules)) return redirect()->back()->withInput()->with('errors',$this->validator->getErrors());
        $name = $this->request->getPost('name');
        $logo = $this->uploadFile('logo','brands');
        $this->bm->insert([
            'name'=>$name,'slug'=>$this->bm->generateSlug($name),
            'description'=>$this->request->getPost('description'),
            'logo'=>$logo,'is_featured'=>$this->request->getPost('is_featured')?1:0,
            'sort_order'=>(int)$this->request->getPost('sort_order'),
        ]);
        return redirect()->to(base_url('admin/brands'))->with('success','Brand created.');
    }
    public function edit(int $id): string {
        $brand = $this->bm->find($id);
        if (!$brand) return redirect()->to(base_url('admin/brands'))->with('error','Not found.');
        return view('admin/brands/form', ['title'=>'Edit Brand','brand'=>$brand,'errors'=>[]]);
    }
    public function update(int $id) {
        $brand = $this->bm->find($id);
        if (!$brand) return redirect()->to(base_url('admin/brands'))->with('error','Not found.');
        $rules = ['name'=>'required|max_length[150]'];
        if (!$this->validate($rules)) return redirect()->back()->withInput()->with('errors',$this->validator->getErrors());
        $name = $this->request->getPost('name');
        $logo = $this->uploadFile('logo','brands') ?? $brand['logo'];
        $this->bm->update($id, [
            'name'=>$name,'slug'=>$this->bm->generateSlug($name,$id),
            'description'=>$this->request->getPost('description'),
            'logo'=>$logo,'is_featured'=>$this->request->getPost('is_featured')?1:0,
            'sort_order'=>(int)$this->request->getPost('sort_order'),
        ]);
        return redirect()->to(base_url('admin/brands'))->with('success','Brand updated.');
    }
    public function delete(int $id) {
        $brand = $this->bm->find($id);
        if ($brand && $brand['logo'] && file_exists(FCPATH.'uploads/'.$brand['logo'])) unlink(FCPATH.'uploads/'.$brand['logo']);
        $this->bm->delete($id);
        return redirect()->to(base_url('admin/brands'))->with('success','Brand deleted.');
    }
    private function uploadFile(string $field, string $folder): ?string {
        $file = $this->request->getFile($field);
        if ($file && $file->isValid() && !$file->hasMoved()) {
            $dir = FCPATH.'uploads/'.$folder.'/';
            if (!is_dir($dir)) mkdir($dir, 0755, true);
            $name = $file->getRandomName();
            $file->move($dir, $name);
            return $folder.'/'.$name;
        }
        return null;
    }
}
