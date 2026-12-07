<?php
namespace App\Controllers;
use App\Models\BrandModel;
use App\Models\ProductModel;

class HomeController extends BaseController {

    public function index(): string {
        // We merge $this->globalData (from BaseController) with the specific page data
        $data = array_merge($this->globalData, [
            'title'             => 'Tick Tick — Make Every Second Count',
            'featured_products' => (new ProductModel())->getFeaturedProducts(),
        ]);
        return view('layouts/main', ['content' => view('home/index', $data), 'pageData' => $data]);
    }

    public function about(): string {
        $data = array_merge($this->globalData, [
            'title'             => 'Tick Tick — Make Every Second Count',
            'featured_products' => (new ProductModel())->getFeaturedProducts(),
        ]);
        return view('layouts/main', ['content' => view('home/about', $data), 'pageData' => $data]);
    }

    public function contact(): string {
        $data = array_merge($this->globalData, [
            'title'             => 'Tick Tick — Make Every Second Count',
            'featured_products' => (new ProductModel())->getFeaturedProducts(),
        ]);
        return view('layouts/main', ['content' => view('home/contact', $data), 'pageData' => $data]);
    }

    public function sendContact() {
        // 1. Define Validation Rules
        $rules = [
            'name'    => 'required|max_length[100]',
            'email'   => 'required|valid_email',
            'message' => 'required|max_length[2000]',
        ];

        // 2. Run Validation
        if (!$this->validate($rules)) {
            return redirect()->back()
                            ->withInput()
                            ->with('errors', $this->validator->getErrors());
        }

        // 3. Collect Data
        $name    = $this->request->getPost('name');
        $email   = $this->request->getPost('email');
        $message = $this->request->getPost('message');

        // 4. Initialize Email Service
        $emailService = \Config\Services::email();

        /**
         * CRITICAL FIX FOR 500 ERROR:
         * Most servers block emails where the "From" address is a Gmail address.
         * We send FROM your domain and set REPLY-TO to the user's email.
         */
        $emailService->setFrom('hello@ticktick.site', 'Tick Tick - Contact Form');
        $emailService->setReplyTo($email, $name); 
        
        $emailService->setTo('tickkk22@gmail.com');
        $emailService->setSubject('New Contact Inquiry — Tick Tick');
        
        // HTML Email Template
        $htmlContent = "
            <div style='font-family: sans-serif; line-height: 1.6; color: #333;'>
                <h2 style='color: #051215;'>New Contact Form Submission</h2>
                <p><strong>Name:</strong> {$name}</p>
                <p><strong>Email:</strong> {$email}</p>
                <hr style='border: 0; border-top: 1px solid #eee;'>
                <p><strong>Message:</strong></p>
                <p style='background: #f9f9f9; padding: 15px; border-radius: 5px;'>" . nl2br(esc($message)) . "</p>
            </div>
        ";

        $emailService->setMessage($htmlContent);
        $emailService->setMailType('html');

        // 5. Send and Handle Success/Failure
        if ($emailService->send()) {
            return redirect()->to(base_url('contact'))
                            ->with('success', 'Your message has been received. We\'ll be in touch shortly.');
        } else {
            $data = $emailService->printDebugger(['headers']);
            log_message('error', $data);

            return redirect()->back()
                            ->withInput()
                            ->with('errors', ['email' => 'Mail delivery failed. Please try contacting us via WhatsApp or Instagram.']);
        }
    }

    public function notFound(): string {
        $data = array_merge($this->globalData, ['title' => '404 — Page Not Found']);
        return view('layouts/main', ['content' => view('errors/custom404', $data), 'pageData' => $data]);
    }
}