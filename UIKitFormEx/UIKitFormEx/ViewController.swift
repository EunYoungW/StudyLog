//
//  ViewController.swift
//  UIKitFormEx
//
//  Created by EunYoung Wang on 8/21/25.
//

import UIKit

class ViewController: UIViewController, UITextFieldDelegate {
  @IBOutlet weak var profileImageView: UIImageView!
  @IBOutlet weak var backgroundImageView: UIImageView!
  @IBOutlet weak var nameTextField: UITextField!
  @IBOutlet weak var emailTextField: UITextField!
  @IBOutlet weak var passwordTextField: UITextField!
  @IBOutlet weak var passwordStrengthLabel: UILabel!
  @IBOutlet weak var ageSlider: UISlider!
  @IBOutlet weak var ageLabel: UILabel!
  @IBOutlet weak var genderSegmentedControl: UISegmentedControl!
  @IBOutlet weak var agreeSwitch: UISwitch!
  @IBOutlet weak var signUpButton: UIButton!
  
  
  
  override func viewDidLoad() {
    super.viewDidLoad()
    setupUI()
  }
  
  func setupUI() {
    passwordStrengthLabel.text = "비밀번호 강도"
    passwordStrengthLabel.textColor = .label
    // 이미지 설정
    profileImageView.image = UIImage(systemName: "person.crop.circle")
    profileImageView.layer.cornerRadius = profileImageView.frame.width / 2
    profileImageView.clipsToBounds = true
    profileImageView.layer.borderWidth = 2
    profileImageView.layer.borderColor = UIColor.white.cgColor
  
    profileImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(selectProfileImage)))
    
    // 텍스트 필드 설정
    [nameTextField,emailTextField,passwordTextField].forEach{
      textField in
      textField?.delegate = self
      textField?.layer.borderColor = UIColor.systemGray4.cgColor
      textField?.layer.borderWidth = 1
      textField?.layer.cornerRadius = 8
      textField?.leftView = UIView(frame: CGRect(x:0, y:0, width: 10, height:0))
      textField?.leftViewMode = .always
    }
    
    passwordTextField.addTarget(self, action: #selector(passwordChanged), for: .editingChanged)
    
    // 슬라이더 설정
    ageSlider.minimumValue = 18
    ageSlider.maximumValue = 100
    ageSlider.value = 25
    ageSlider.addTarget(self, action: #selector(ageSliderChanged), for: .valueChanged)
    updateAgeLabel()
    
    // Segmented 선택지 변경
    genderSegmentedControl.removeAllSegments()
    genderSegmentedControl.insertSegment(withTitle: "남자", at: 0, animated: false)
    genderSegmentedControl.insertSegment(withTitle: "여자", at: 1, animated: false)
    
    genderSegmentedControl.selectedSegmentIndex = 0
    genderSegmentedControl.addTarget(self, action: #selector(segmentChanged), for: .valueChanged)
    
    // 버튼 설정
    signUpButton.layer.cornerRadius = 10
    signUpButton.isEnabled = false
    signUpButton.alpha = 0.6 //?
    signUpButton.setTitle("완료", for: .normal)
    signUpButton.layer.shadowColor = UIColor.black.cgColor
    signUpButton.layer.shadowOpacity = 0.4
    signUpButton.layer.shadowRadius = 3
    signUpButton.layer.masksToBounds = false // 그림자가 테두리 밖으로 보여지게 함
  }
  
  @objc func segmentChanged(_ sender: UIViewController) {
    print("성별 전환")
  }
  
  @objc func selectProfileImage() {
    // 이미지 선택로직
    print("프로필 이미지 선택")
  }
  
  @objc func passwordChanged(_ textField: UITextField) {
    guard let password = textField.text else { return }
    
    let strength = calcuatePasswordStrength(password)
    passwordStrengthLabel.text = strength.text
    passwordStrengthLabel.textColor = strength.color
    
    validateForm()
  }
  
  func calcuatePasswordStrength(_ password: String) -> (text: String, color: UIColor) {
    if password.count < 6 {
      return ("너무 짧음", .systemRed)
    } else if password.count < 8 {
      return ("약함", .systemOrange)
    } else if password.rangeOfCharacter(from: .decimalDigits) != nil &&
                password.rangeOfCharacter(from: .uppercaseLetters) != nil {
        return ("강함", .systemGreen)
    } else{
        return ("보통", .systemYellow)
      }
  }
  
  func validateForm() {
    let isValid = !(nameTextField.text?.isEmpty ?? true) &&
    !(emailTextField.text?.isEmpty ?? true) &&
    (passwordTextField.text?.count ?? 0) >= 6 &&
    agreeSwitch.isOn
    
    signUpButton.isEnabled = isValid
    signUpButton.alpha = isValid ? 1 : 0.6
  }
  
  @IBAction func ageSliderChanged(_ sender: UISlider) {
    updateAgeLabel()
  }
  
  func updateAgeLabel() {
    ageLabel.text = "\(Int(ageSlider.value))세"
  }
  
  @IBAction func agreeSwitchValueChanged(_ sender: UISwitch) {
    validateForm()
  }
  
  @IBAction func signUpButtonTapped(_ sender: UIButton) {
    // 회원가입처리
    print("회원가입 시도")
  }


}

