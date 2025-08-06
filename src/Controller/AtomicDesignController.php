<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class AtomicDesignController extends AbstractController
{
    #[Route('/', name: 'home')]
    public function home(): Response
    {
        return $this->render('pages/home/index.html.twig');
    }

    #[Route('/atomic-design/button', name: 'atomic_design_button')]
    public function buttonExample(): Response
    {
        return $this->render('pages/home/button-example.html.twig');
    }
}
