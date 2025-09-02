//
//  ELKViewController.swift
//  test1
//
//  Created by Олюшкин Максим Константинович on 22.08.2025.
//


import UIKit
import SIDSDK
import SnapKit

final class ELKViewController: UIViewController, UITableViewDataSource, SIDTableViewHeightDelegate {

	private let elkWidth: CGFloat
	private let elkHeight: CGFloat
	private var userID: String = UUID().uuidString


	private var personalCabinetArr: [SIDPersonalCabinetManager?] = []

	init(elkWidthPercentage: CGFloat, elkHeight: CGFloat) {
		self.elkWidth = UIScreen.main.bounds.width * elkWidthPercentage - 17
		self.elkHeight = elkHeight
		super.init(nibName: nil, bundle: nil)
	}

	required init?(coder: NSCoder) {
		self.elkWidth = UIScreen.main.bounds.width * 1 - 17
		self.elkHeight = 0
		super.init(coder: coder)
	}


	private lazy var tableView: UITableView = {
		let tableView = UITableView()
		tableView.rowHeight = UITableView.automaticDimension
		tableView.estimatedRowHeight = 88
		tableView.dataSource = self
		tableView.allowsSelection = false
		return tableView
	}()

	override func viewDidLoad() {
		super.viewDidLoad()
		setup()
	}

	private func setup() {
		view.backgroundColor = .blue
		view.addSubview(tableView)


		tableView.snp.makeConstraints { make in
			make.trailing.bottom.leading.top.equalToSuperview()
		}

		let pcFacroty = SIDPersonalCabinetContainerFactory()

		// Рома-поинт, фича по тестированию второго контейнера
		let pc1 = pcFacroty.createContainer(additionalPath: nil,
											version: nil,
											heightDelegate: self,
											elkEventHandler: self)
		let pc2 = pcFacroty.createContainer(additionalPath: "offer",
											version: 3,
											heightDelegate: self,
											elkEventHandler: self)


		personalCabinetArr.append(pc1)
		personalCabinetArr.append(pc2)
		tableView.isHidden = false
		tableView.reloadData()
	}

	func updateHeight() {
		tableView.beginUpdates()
		tableView.endUpdates()
	}

	func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
		return 8
	}

	func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
		var cell: UITableViewCell = UITableViewCell()

		if indexPath.row == 1 {
			cell = personalCabinetCell(personalCabinetManager: personalCabinetArr[0])
		} else if indexPath.row == 4 {
			cell = personalCabinetCellSingle(personalCabinetManager: personalCabinetArr[1])
		} else {
			cell = UITableViewCell()
			cell.textLabel?.text = "L10n.Ui.Features.Elk.partnersContent"
		}
		cell.backgroundColor = .clear
		return cell
	}

	private func personalCabinetCellSingle(personalCabinetManager: SIDPersonalCabinetManager?) -> UITableViewCell {
		guard let personalCabinetManager else {
			return UITableViewCell()
		}

		let pcTableView = personalCabinetManager.tableView
		pcTableView.translatesAutoresizingMaskIntoConstraints = false

		let tableViewCell = UITableViewCell()
		tableViewCell.contentView.addSubview(pcTableView)

		NSLayoutConstraint.activate([
			pcTableView.trailingAnchor.constraint(equalTo: tableViewCell.contentView.trailingAnchor, constant: -15),
			pcTableView.topAnchor.constraint(equalTo: tableViewCell.contentView.topAnchor),
			pcTableView.bottomAnchor.constraint(equalTo: tableViewCell.contentView.bottomAnchor),
			pcTableView.leadingAnchor.constraint(equalTo: tableViewCell.contentView.leadingAnchor, constant: 15),
		])

		// Рома-поинт, фича по отправке событий елк партнером через нас
		SID.events.sendElkEvent(eventType: .show, widgetType: .infoCard, widgetName: .prime, status: .active, avatar: nil)
		return tableViewCell
	}

	private func personalCabinetCell(personalCabinetManager: SIDPersonalCabinetManager?) -> UITableViewCell {
		guard let personalCabinetManager else {
			return UITableViewCell()
		}
		let leftSideView = UIView()
		leftSideView.backgroundColor = .systemGray2
		leftSideView.translatesAutoresizingMaskIntoConstraints = false

		let pcTableView = personalCabinetManager.tableView
		pcTableView.translatesAutoresizingMaskIntoConstraints = false

		let tableViewCell = UITableViewCell()
		tableViewCell.contentView.addSubview(leftSideView)
		tableViewCell.contentView.addSubview(pcTableView)


		NSLayoutConstraint.activate([
			pcTableView.trailingAnchor.constraint(equalTo: tableViewCell.contentView.trailingAnchor, constant: -15),
			pcTableView.topAnchor.constraint(equalTo: tableViewCell.contentView.topAnchor),
			pcTableView.bottomAnchor.constraint(equalTo: tableViewCell.contentView.bottomAnchor),
			pcTableView.widthAnchor.constraint(equalToConstant: elkWidth),

			leftSideView.leadingAnchor.constraint(equalTo: tableViewCell.contentView.leadingAnchor, constant: 15),
			leftSideView.topAnchor.constraint(equalTo: tableViewCell.contentView.topAnchor),
			leftSideView.bottomAnchor.constraint(equalTo: tableViewCell.contentView.bottomAnchor),
			leftSideView.trailingAnchor.constraint(equalTo: pcTableView.leadingAnchor, constant: -4)
		])
		if elkHeight != 0 {
			leftSideView.heightAnchor.constraint(equalToConstant: elkHeight).isActive = true
		} else {
			leftSideView.heightAnchor.constraint(equalTo: pcTableView.heightAnchor).isActive = true
		}
		// Рома-поинт, фича по отправке событий елк партнером через нас
		SID.events.sendElkEvent(eventType: .show, widgetType: .infoCard, widgetName: .prime, status: .active, avatar: nil)
		return tableViewCell
	}

	var preferredHeight: CGFloat {
		return elkHeight
	}

	@objc private func updateDataAction() {
		personalCabinetArr.forEach { $0?.updateData() }
	}

	@objc private func updateUserIdAction() {
		userID = UUID().uuidString
		SID.settings.applyMainPreferences(userID: userID)
	}
}

extension ELKViewController: SIDElkEventHandler {

	func openWidgetELK(widgetName: String, clickCallback: String) {
		print("🆔🆔🆔 Отправлен callback партнеру через метод OpenWidgetELK с параметрами: widgetName: \(widgetName), clickCallback: \(clickCallback)")
	}

	func handleEvent(elkEvent: SIDSDK.SIDElkEvent) {

	}
}

extension ELKViewController: SIDWebViewDelegateProtocol {

	func reloginStatus(result: SIDSDK.SIDAuthResponse, continueAppToWeb: (String?) -> Void) {
	}

	func webViewReject() {
	}

	func reloginStatus(result: SIDSDK.SIDAuthResponse) {
	}
}

