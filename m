Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961853;
	b=YaOUkxB+6Mphf6WirKcMkTgYdQOwEfhARx98/h0nqPOjYOCpVMyNG98Tso6q03qk4uzH
	 aW+sxC8wTCmrGw+Snsw1YxwGfPZzsW2g2vXqBEEJKEvvswqGl5UFzp/ZSBjp2cGrImsiT
	 K1XPftUwp9GEeRTwcP8sk6/1GPh29Xa3efen58iLyimjokpt2Y+kebIFStrzuU4uhlH66
	 yN0xndxlTkiNvpTiAzAJ2pKfHXqBZwayj+unwu2B/o0aP4+c4btoW7UJlVjkkBn9SSZwB
	 ThmC3NGN7yhtUXLoeWOOut3zXKofgjt2m4LkgzyzEIHs3SJLg/4f4kZ5TwefIp10bEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961853;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=r/4qBx3DIGWWBytDm0/dy2Dzf8lWttaMTy2FlWW8gBU=;
	b=z83kMf/AHc6rR4ZtILniucvcYUwaNCryekaYHvjNtJDtGMU9BVksPs3oItivNZ3wNBXT
	 wZnZNXI7q3FKo6cikrG64UyTQ1hHVE2FL258YMZzVMRoP6e2fBXaumbLeAFB2dFRsHQpF
	 98vzpSBSBiTl8BlmvylpdKhlaC+vcF/m2D5okCKaLQydFQbGg7arnxEUU3b0eVf93j7yx
	 esUZRif20ZnL67Mkb3+U+/1WH/Xv53S3HcvA39y/12qnWjpYRg5/LJxIi+im1kpzgxxrs
	 sL3ne+AdeHjKYFZ5SIbppyLKf48I0aofEFHiwYB6uWeuoiqaO401vtvKJpjESNvbbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b482Vo6e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F1A606A31A
	for <soc@lists.linux.dev>; Fri, 11 Dec 2026 04:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b482Vo6e
Received: by smtp.kernel.org (Postfix)
	id EEBD61F00A04; Fri, 11 Dec 2026 04:04:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFD91F0093B;
	Fri, 11 Dec 2026 04:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961852;
	bh=r/4qBx3DIGWWBytDm0/dy2Dzf8lWttaMTy2FlWW8gBU=;
	h=From:To:Cc:Subject:Date;
	b=b482Vo6ejb9lFQNetMEXWl22nQrmymINvx2j0Je37i4YKABbWZ+o89KLLpfFLL12v
	 ZIKb23jaePXyP+zAFE2PElnxCDPkY75CvWG1M98rdbfC+HK52r6QaOPtdx5j8qi/+F
	 ieBRL6PZglhP4Wh6KR76lfh5UAnsvoGAUEddfRIMWYq9W4bTqnx3lyH261QW1Ab9WU
	 qsIW3KCrlqUFEPY50XsqPgxdscGZO4l2m+orK+FA0rAD2kgB3d8MVgKERQ19Rz4UCc
	 cDir1VvCsyJKzsptfShrAe+gkkKOu1Zdwmu64RLprXHe2f2+LRO0m12l9/NtZr1+qW
	 h4nqZDGyrmdyw==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Rapaille <arapaille@atlr-engineering.com>,
	Hardeep Sharma <hardeep.sharma@oss.qualcomm.com>
Subject: [GIT PULL] More Qualcomm Arm32 DeviceTree fixes for v7.5
Date: Thu, 10 Dec 2026 22:04:08 -0600
Message-ID: <20261211040409.829149-1-andersson@kernel.org>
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


The following changes since commit ae2005cea2e4f84692268e54199bb03f5c6f4558:

  arm: dts: qcom: sdx65: Align multiple property data (2026-11-07 16:00:03 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm32-for-7.5-2

for you to fetch changes up to e610bb097b5d84dd4e988da2495753bfc67a77a7:

  ARM: dts: qcom: kuno: Add unit address to memory node (2026-12-02 21:34:32 -0600)

----------------------------------------------------------------
More Qualcomm Arm32 DeviceTree fixes for v7.5

Set the MSM8974 WCNSS Wi-Fi transmit and receive interrupts to
level-high so the driver can probe again after a WCNSS restart.

Add the missing unit address to the Kuno memory node to fix DeviceTree
compiler and schema diagnostics without changing the placeholder that
the bootloader fills in.

----------------------------------------------------------------
Alexandre Rapaille (1):
      ARM: dts: qcom: msm8974: Fix WCNSS wifi interrupt trigger type

Hardeep Sharma (1):
      ARM: dts: qcom: kuno: Add unit address to memory node

 arch/arm/boot/dts/qcom/qcom-kuno.dtsi    | 2 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)
