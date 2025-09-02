//
//  ViewController.swift
//  test1
//
//  Created by Олюшкин Максим Константинович on 22.08.2025.
//

import UIKit
import SIDSDK

class ViewController: UIViewController {


	private lazy var loginButton: SIDLoginButton = {
		let button = SIDLoginButton(type: .white, textType: .pursue, desiredSize: CGSize(width: 30, height: 50), observer: nil)
		button.setBorderColor(.black)
		button.setCornerRadius(.max)
		return button
	}()


	override func viewDidLoad() {
		super.viewDidLoad()

		SID.initializer.initialize(stand: .ift)
		SID.settings.applyMainPreferences(clientID: "7ed00051-9efa-4fbb-a18f-7bd39a20fcca",
										  partnerName: "Okko",
										  partnerProfileUrl: "https://anker.valiev.xyz/elk-mock/ios")
		let uiPreferences = SIDUIPreferences(
			texts: SIDTexts(
//				titleError: "Заголовок ошибки",
//				descriptionError: "Большое описание ошибки с пожеланиями для пользователя",
//				buttonError: "Повторить"
			),
			themeColor: SIDColor(light: .black, dark: .green),
			elkErrorType: .type3,
			elkHorizontalPadding: 15,
			network: SIDNetwork(versionELK: nil, headersELK: [:])
		)
		SID.settings.applyUIPreferences(preferences: uiPreferences)


		view.backgroundColor = .red
		view.addSubview(loginButton)


		NSLayoutConstraint.activate([
			loginButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
			loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
			loginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
			loginButton.heightAnchor.constraint(equalToConstant: 44),
			])

		// Do any additional setup after loading the view.
	}


}
