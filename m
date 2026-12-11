Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960361;
	b=3QIiVbyqsnBxJi0F9q5qs/ofj2cD7uXAU6oF+51NiyIu/xPJXJJnTXCWV+5Z8lBsBmD1
	 SNOQsTJJnI2fFM5J6W2mVzDnFwG2yJskB0O9t2gJ9PZ5ioXjfTqesH5B/2NxH/8JtwYaF
	 He3CDE/zgBbU6Z60t5JmDE6cBXiGARRABn1k+dr09ihIWyj/VWlcHlDIlCVc1OY3Ng/Cf
	 0ICzpgCCNmnbGvzKEDYCYktRWRR+C6eaB/ywibRlsk8oNFG/lsrjOeV7l6sPwEG8kWWlb
	 gjWvvE9yvzh+nUFvBR1nCXbqbWqF6sny0KzeW3PfmPKA16dEMS8xeZFotUZfmWlodQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960361;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qTMUrPNd8wCpllof4l/rt5/rZgOlEpFqdsaxc/K3DVY=;
	b=K6QZiE4KIabL3AVcnqf14OszS+F9PjJZUlqr8otjGKtC88hcCB4tHKAPQbJUNdVzsX8H
	 GODud/n9cUcaesZmpcxDkzlMM80E6+oDHUBAWFtOeS+CM9HJ0RgzO5DtpDJHbouBc/eqO
	 lV5/+beTmL1umwaf4tU0tSdvohKit8O/ESVmpWvzeA7jzuF/17SDkvQTTY0fxvSD2GfSO
	 /neuHfGPGi6KeKT5rtG7/nLEUoPLm4xGnj7iTbDcMH8lBR2w7LeFHmIkluWV+6uX3sRNh
	 zfcDmgJrvSYS2yaE8vCADoztZEyRGJJpMmHJh5z/UwX8sBVVCSovIPDIPZz1HApnk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpa0z3CW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7A4606A31A
	for <soc@lists.linux.dev>; Fri, 11 Dec 2026 03:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpa0z3CW
Received: by smtp.kernel.org (Postfix)
	id 6AACC1F00A04; Fri, 11 Dec 2026 03:39:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9A261F0093B;
	Fri, 11 Dec 2026 03:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796960361;
	bh=qTMUrPNd8wCpllof4l/rt5/rZgOlEpFqdsaxc/K3DVY=;
	h=From:To:Cc:Subject:Date;
	b=Mpa0z3CWOvQlKFL0FbfwErBVUXPboDi81ghiPSId0nN3Udi+nFq/cX1aAE4kc7cep
	 j2VKlV9poZN2epXdQRs0z5d1NNz+UpOK/kvk1HNHG3fxu8BWn163EswDBMEgonMyIz
	 mTTRp3qgsphIArjMfdP8iTS1vvgpNX3vC+KBvZ9KrVG7zjcqSMiyTx0T2VyNwqn/kF
	 ep+oPYiMdwOc2STuLvQrf/tsiYkEepypO+RYM7zcS6Vet8Y1m492JnhIjvLQBojjxx
	 Ml7guwM+Lx009St2KKx8Xi0i5SfSQffXfUC7YaUE5Ydwzb1tNzx8U30cwd0cTp4MDU
	 wVnsaF9E4P3Lw==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] One more Arm64 DeviceTree fix for 7.4
Date: Thu, 10 Dec 2026 21:39:17 -0600
Message-ID: <20261211033918.825137-1-andersson@kernel.org>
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


The following changes since commit 67b58fac77db8d2653e53266f62964cba96397fb:

  arm64: dts: qcom: ipq6018: Drop undocumented 'qcom,ipq6018-wcss-pil' (2026-11-07 18:49:24 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-fixes-for-7.4-2

for you to fetch changes up to c9ce314711bc587963f3a2d90400df95eb4e4cf0:

  arm64: dts: qcom: lemans: fix iommus SID mask for ethernet nodes (2026-12-02 16:16:27 -0600)

----------------------------------------------------------------
One more Arm64 DeviceTree fix for 7.4

Fix the incorrect SMMU stream ID for the two Ethernet nodes on Lemans
which are rejected by the hypervisor and results in the platform failing
to boot.

----------------------------------------------------------------
Bartosz Golaszewski (1):
      arm64: dts: qcom: lemans: fix iommus SID mask for ethernet nodes

 arch/arm64/boot/dts/qcom/lemans.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
