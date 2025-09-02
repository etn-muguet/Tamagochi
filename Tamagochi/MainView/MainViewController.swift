//
//  MainViewController.swift
//  Tamagochi
//
//  Created by 김현지 on 8/22/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa

class MainViewController: UIViewController {
    
    let viewModel = MainViewModel()
    
    let disposeBag = DisposeBag()

    
    let messageView = UIImageView()
    var messageLabel = UILabel.customLabel(title: "", textAlignment: .center, size: 15)
    let tamaImage = UIImageView()
    let conditionLabel = UILabel.customLabel(title: "반짝반짝 타마고치이", textAlignment: .center, size: 15)
    let levelLabel = UILabel.customLabel(title: "", textAlignment: .center, size: 13)
    let riceCountLabel = UILabel.customLabel(title: "", textAlignment: .center, size: 13)
    let waterCountLabel = UILabel.customLabel(title: "", textAlignment: .center, size: 13)
    let riceTextField = UITextField()
    let waterTextField = UITextField()
    let riceButton = UIButton()
    let waterButton = UIButton()
    let stackView = UIStackView()
    let stackView2 = UIStackView()
    let stackView3 = UIStackView()
    
    let naviButton = UIBarButtonItem(image: UIImage(systemName: "person"), style: .plain, target: nil, action: nil)


    override func viewDidLoad() {
        super.viewDidLoad()

        configureHierarchy()
        configureLayout()
        configureView()
        
        bind()
        

    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        let nickname = UserDefaults.standard.string(forKey: "nickname") ?? ""
        
        navigationItem.title = "\(nickname)님의 다마고치"
        
//        bind()//메세지 유저디폴트도 바뀌지만 설정화면으로 넘어갈 때 화면전환 여러번됨
        
        
    }
    func bind() {
        
        naviButton.rx.tap
            .bind(with: self) { owner, _ in
                let vc = SettingViewController()
                owner.navigationController?.pushViewController(vc, animated: true)
            }
            .disposed(by: disposeBag)
        
        let input = MainViewModel.Input(riceButton: riceButton.rx.tap, waterButton: waterButton.rx.tap,riceText: riceTextField.rx.text.orEmpty,waterText: waterTextField.rx.text.orEmpty)
        
        let output = viewModel.transform(input: input)
        
        output.riceCount
            .bind(to: riceCountLabel.rx.text)
            .disposed(by: disposeBag)
        
        output.waterCount
            .bind(to: waterCountLabel.rx.text)
            .disposed(by: disposeBag)
        
        output.levelCount
            .bind(to: levelLabel.rx.text)
            .disposed(by: disposeBag)
        
        output.messegeText
            .bind(to: messageLabel.rx.text)
            .disposed(by: disposeBag)
        
        
        
        
    
    }

    



}

extension MainViewController: ViewDesignProtocol {
    func configureHierarchy() {
        
        view.addSubview(messageView)
        messageView.addSubview(messageLabel)
        
        view.addSubview(tamaImage)
        view.addSubview(conditionLabel)
        
        view.addSubview(stackView)
        stackView.addArrangedSubview(levelLabel)
        stackView.addArrangedSubview(riceCountLabel)
        stackView.addArrangedSubview(waterCountLabel)
        
        view.addSubview(stackView2)
        stackView2.addArrangedSubview(riceTextField)
        stackView2.addArrangedSubview(riceButton)
        
        view.addSubview(stackView3)
        stackView3.addArrangedSubview(waterTextField)
        stackView3.addArrangedSubview(waterButton)

    }
    
    func configureLayout() {
        
        messageView.snp.makeConstraints { make in
            make.top.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.height.equalTo(180)
        }
        messageLabel.snp.makeConstraints { make in
            make.top.horizontalEdges.equalToSuperview().inset(10)
            make.bottom.equalToSuperview().inset(30)
        }
        tamaImage.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.size.equalTo(150)
            make.top.equalTo(messageView.snp.bottom).offset(5)
        }
        conditionLabel.snp.makeConstraints { make in
            make.top.equalTo(tamaImage.snp.bottom).offset(10)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(50)
            make.height.equalTo(20)
        }
        stackView.snp.makeConstraints { make in
            make.top.equalTo(conditionLabel.snp.bottom).offset(5)
            make.width.equalTo(250)
            make.centerX.equalToSuperview()
        }
        stackView2.snp.makeConstraints { make in
            make.top.equalTo(stackView.snp.bottom).offset(20)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(30)
            make.height.equalTo(40)
        }
        stackView3.snp.makeConstraints { make in
            make.top.equalTo(stackView2.snp.bottom).offset(10)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(30)
            make.height.equalTo(40)
        }
        
        
    }
    
    func configureView() {
        
//        navigationItem.title = "대장님의 다마고치"
        
        navigationItem.rightBarButtonItem = naviButton
        
//        messageView.backgroundColor = .systemBlue
        messageView.image = .bubble
        
//        tamaImage.backgroundColor = .systemBlue
        tamaImage.image = UIImage(named: "1-1")
        
        stackView.distribution = .fillProportionally
        
        stackView2.distribution = .fill
        stackView2.spacing = 10
        
        stackView3.distribution = .fill
        stackView3.spacing = 10

 
        riceButton.configuration = .customButton(image: "carrot", title: "밥 먹기")
        riceButton.layer.cornerRadius = 10
        riceButton.layer.borderColor = UIColor.systemIndigo.cgColor
        riceButton.layer.borderWidth = 1
        riceButton.clipsToBounds = true
        

        waterButton.configuration = .customButton(image: "drop.circle", title: "물 먹기")
        waterButton.layer.cornerRadius = 10
        waterButton.layer.borderColor = UIColor.systemIndigo.cgColor
        waterButton.layer.borderWidth = 1
        waterButton.clipsToBounds = true

        
        riceTextField.placeholder = "밥주세용"

        
        
        waterTextField.placeholder = "물주세용"

        
        
        
        //이렇게 하면 적용안됨.
//        messageLabel = .customLabel(title: "안ㄴ어ㅠ미리ㅏㅓ론ㅇㅁ러ㅘㄴ뢰노라몰미ㅏㅓ노리놀ㄴㄹㄴ", textAlignment: .center, size: 14)
        
//        messageView.isUserInteractionEnabled = true//??
    }
    
    
}
