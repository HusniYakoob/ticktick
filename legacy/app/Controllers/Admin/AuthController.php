<?php
namespace App\Controllers\Admin;
use App\Controllers\BaseController;
use App\Models\UserModel;
class AuthController extends BaseController {
    public function login(): string {
        if (session()->get('admin_logged_in')) return redirect()->to(base_url('admin/dashboard'));
        return view('admin/login', ['title'=>'Admin Login — Tick Tick']);
    }
    public function doLogin() {
        $rules = ['username'=>'required','password'=>'required'];
        if (!$this->validate($rules)) return redirect()->back()->withInput()->with('error','Please fill in all fields.');
        $um   = new UserModel();
        $user = $um->findByUsername($this->request->getPost('username'));
        if (!$user || !$um->verifyPassword($this->request->getPost('password'), $user['password'])) {
            return redirect()->back()->withInput()->with('error','Invalid username or password.');
        }
        session()->set([
            'admin_logged_in' => true,
            'admin_id'        => $user['id'],
            'admin_username'  => $user['username'],
            'admin_role'      => $user['role'],
        ]);
        return redirect()->to(base_url('admin/dashboard'));
    }
    public function logout() {
        session()->destroy();
        return redirect()->to(base_url('admin/login'))->with('success','You have been logged out.');
    }
}
