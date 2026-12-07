<?php
namespace App\Controllers\Admin;
use App\Controllers\BaseController;
use App\Models\UserModel;
class UsersController extends BaseController {
    private UserModel $um;
    public function __construct() { $this->um = new UserModel(); }

    private function isSuperAdmin(): bool {
        return session()->get('admin_role') === 'superadmin';
    }
    public function index(): string {
        if (!$this->isSuperAdmin()) return redirect()->to(base_url('admin/dashboard'))->with('error','Access denied.');
        return view('admin/users/index', ['title'=>'Users','users'=>$this->um->orderBy('created_at','DESC')->findAll()]);
    }
    public function create(): string {
        if (!$this->isSuperAdmin()) return redirect()->to(base_url('admin/dashboard'))->with('error','Access denied.');
        return view('admin/users/form', ['title'=>'Add User','user'=>null,'errors'=>[]]);
    }
    public function store() {
        if (!$this->isSuperAdmin()) return redirect()->to(base_url('admin/dashboard'))->with('error','Access denied.');
        $rules = [
            'username'=>'required|min_length[3]|max_length[100]|is_unique[users.username]',
            'email'   =>'required|valid_email|is_unique[users.email]',
            'password'=>'required|min_length[6]',
            'role'    =>'required|in_list[superadmin,admin]',
        ];
        if (!$this->validate($rules)) return redirect()->back()->withInput()->with('errors',$this->validator->getErrors());
        $this->um->insert([
            'username'=>$this->request->getPost('username'),
            'email'   =>$this->request->getPost('email'),
            'password'=>$this->um->hashPassword($this->request->getPost('password')),
            'role'    =>$this->request->getPost('role'),
            'is_active'=>1,
        ]);
        return redirect()->to(base_url('admin/users'))->with('success','User created.');
    }
    public function edit(int $id): string {
        if (!$this->isSuperAdmin()) return redirect()->to(base_url('admin/dashboard'))->with('error','Access denied.');
        $user = $this->um->find($id);
        if (!$user) return redirect()->to(base_url('admin/users'))->with('error','Not found.');
        return view('admin/users/form', ['title'=>'Edit User','user'=>$user,'errors'=>[]]);
    }
    public function update(int $id) {
        if (!$this->isSuperAdmin()) return redirect()->to(base_url('admin/dashboard'))->with('error','Access denied.');
        $user = $this->um->find($id);
        if (!$user) return redirect()->to(base_url('admin/users'))->with('error','Not found.');
        $rules = [
            'username'=>"required|min_length[3]|is_unique[users.username,id,{$id}]",
            'email'   =>"required|valid_email|is_unique[users.email,id,{$id}]",
            'role'    =>'required|in_list[superadmin,admin]',
        ];
        if (!$this->validate($rules)) return redirect()->back()->withInput()->with('errors',$this->validator->getErrors());
        $update = [
            'username'=>$this->request->getPost('username'),
            'email'   =>$this->request->getPost('email'),
            'role'    =>$this->request->getPost('role'),
            'is_active'=>$this->request->getPost('is_active')?1:0,
        ];
        $pw = $this->request->getPost('password');
        if ($pw) $update['password'] = $this->um->hashPassword($pw);
        $this->um->update($id, $update);
        return redirect()->to(base_url('admin/users'))->with('success','User updated.');
    }
    public function delete(int $id) {
        if (!$this->isSuperAdmin()) return redirect()->to(base_url('admin/dashboard'))->with('error','Access denied.');
        if ($id === (int)session()->get('admin_id')) return redirect()->back()->with('error','Cannot delete your own account.');
        $this->um->delete($id);
        return redirect()->to(base_url('admin/users'))->with('success','User deleted.');
    }
}
