//
//  AuthenticationViewController.swift
//  DiaryApp
//
//  Created by Giovanni Chavez on 30/01/26.
//

import UIKit

class AuthenticationViewController: UIViewController {
    
    private let viewModel = AuthenticationViewModel()
    
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "logo") // 👈 Asegúrate de tener esta imagen en Assets
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let logoLabel: UILabel = {
        let label = UILabel()
        label.text = "My Diary Location"
        label.numberOfLines = 0
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 40, weight: .bold)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let authButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Use FaceID", for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 20, weight: .semibold)
        btn.backgroundColor = .systemGreen
        btn.setTitleColor(.white, for: .normal)
        btn.layer.cornerRadius = 12
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        setupBindings()
    }
    
    private func setupUI() {
        view.addSubview(logoImageView)
        view.addSubview(logoLabel)
        view.addSubview(authButton)
        
        NSLayoutConstraint.activate([
            // ImageView arriba y centrado
            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 150),
            logoImageView.heightAnchor.constraint(equalToConstant: 150),
            
            // Label debajo de la imagen
            logoLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 24),
            logoLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            // Botón debajo del label
            authButton.topAnchor.constraint(equalTo: logoLabel.bottomAnchor, constant: 40),
            authButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            authButton.widthAnchor.constraint(equalToConstant: 300),
            authButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        authButton.addTarget(self, action: #selector(didTapAuth), for: .touchUpInside)
    }
    
    private func setupBindings() {
        viewModel.onAuthSuccess = { [weak self] in
            guard let self = self else { return }

            let listVC = DiaryListTableViewController()
            let nav = UINavigationController(rootViewController: listVC)
            nav.modalPresentationStyle = .fullScreen
            
            if let window = self.view.window {
                window.rootViewController = nav
                UIView.transition(
                    with: window,
                    duration: 0.3,
                    options: .transitionCrossDissolve,
                    animations: nil
                )
            }
        }
        
        viewModel.onAuthError = { errorMsg in
            debugPrint(errorMsg)
        }
    }
    
    @objc private func didTapAuth() {
        viewModel.authenticate()
    }
}
