Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961741;
	b=m7H9FkKYNfqvK0iwJbJx/6Zr13zv/a4KFVW7VtsxPiJ2Xru9MDiqFxT2w5F1ob2ZRCgu
	 3jocTGtOy7O2C2UoQOiUg83amK44wy8bduPqlK95cE/5NxZFqJb/Cliz5baiEApxi68G9
	 MZlJn9n9ccX4P2irKQEK/mgZ3V3/ARHquj6kF02FiAJtW0QzdW4Y7vLJVocnNqksk8cZG
	 4ExChApZnSwSA1IOONHatXQkg9nZGxWvExSiJg/1QbcPGNov1AAN1nxKdhjLXNAm3Li2R
	 pnpARLVQiovyWeM05SxPIrvjAoEmLPMN84RU0ZWX2qGQAQ8MP1NpSC22ndNAYZDbe5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961741;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EExVSsRLzPGEwpnFP6QibFZUHP0itqfedxPyLZyvcrk=;
	b=UM/yrNutJgann6Vp3kegEj0Maa5Dw13VpoQyXKAHuVTFr+GUQEUTy54emoLQCKbkkE20
	 hNZvJB7uteR8mWDi+8CuIBJtZxxq3PXKAmNaE8+CiH/uVIjnCYmqfSPu1DWxHhG2vtd7z
	 VtyjQML8qdOu6OUoGF2HemLteUspHreMCdcmW8wwzXF4Ej3P8n9wgB422p7fXjIAbP4Kb
	 Uf2ka79HOCKX6/UEGfzBlZPSrwyIMRkUUfnF8kjlfk2oGf8UD3HLKns0VSrxfqiPSxGo6
	 8DHbcdvzX/7y9+2NW7wZaU9iSgVvyFAG/SeUw6y2sFp1K0lF8Z9L2bu/wiB3U/GZSCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB+fdzPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4201606A31D
	for <soc@lists.linux.dev>; Fri, 11 Dec 2026 04:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB+fdzPj
Received: by smtp.kernel.org (Postfix)
	id 7085F1F0092B; Fri, 11 Dec 2026 04:02:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B488E1F0093B;
	Fri, 11 Dec 2026 04:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961741;
	bh=EExVSsRLzPGEwpnFP6QibFZUHP0itqfedxPyLZyvcrk=;
	h=From:To:Cc:Subject:Date;
	b=nB+fdzPj0ih6hZemjwdBsv6fIKDc2/H/PIuFJkgXFnDYOgK2B5ui+SgQZxWNPJzEV
	 T1MnKHR3EFvLKXanB2m2ZAVLVrjxya2cSBfp1DDuhuX4ao2n7ebkvXEvIzIvTuUhYq
	 ieozV3QgdgcVyU9z30bwtchbIeeULDW1UF/u7effBl5QoxYV+Ai0n2PbG93PWDltMr
	 C+wV4ZMyXsrELHdUZWREK58x5w9K+57Ms+0F8ajIzBXQS4Qf0B333V1kk2E7fhuipy
	 ZulpKL2lieQTRFy0zQm3KCwRmEzFkE+IKxtA66k4mednDk31R+UzMLQEX/8x32HdzJ
	 15bCtKWOCNxfg==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [GIT PULL] More Qualcomm Arm64 defconfig updates for v7.5
Date: Thu, 10 Dec 2026 22:02:17 -0600
Message-ID: <20261211040219.828692-1-andersson@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit


The following changes since commit 1ff72de9902a955b8446bba2c56942028c1425ea:

  arm64: defconfig: Enable Novatek NT37705 panel (2026-11-16 17:44:40 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-defconfig-for-7.5-2

for you to fetch changes up to 0b7588cf614726a2e1ec445975d63813e34daab7:

  arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers (2026-12-09 12:47:46 -0600)

----------------------------------------------------------------
More Qualcomm Arm64 defconfig updates for v7.5

Enable the SCMI-managed SGMII/SerDes PHY driver for Ethernet on the
Qualcomm SA8255P Ride board and the onsemi FUSB15201 USB Type-C
controller driver for USB on the Qualcomm Nord Ride SX and RRD boards.

Enable the SDCA class driver and WCD9378 codec for headset audio on
Glymur systems, including the Qualcomm Glymur CRD, Lenovo ThinkPad
T14s Gen 7, and ASUS Zenbook A16. Enable the PCM1681 and ADAU1977 I2C
codec drivers for playback and capture on the Qualcomm Nord Ride and
RRD boards.

----------------------------------------------------------------
Bartosz Golaszewski (1):
      arm64: defconfig: enable the SerDes PHY for Qualcomm SA8255p

Mohammad Rafi Shaik (1):
      arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers

Shawn Guo (1):
      arm64: defconfig: Enable FUSB15201 Type-C controller driver

Srinivas Kandagatla (1):
      arm64: defconfig: enable SDCA class driver and WCD9378 codec

 arch/arm64/configs/defconfig | 7 +++++++
 1 file changed, 7 insertions(+)
