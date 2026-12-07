Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649099;
	b=n6hs13ZNqD3HwiVqQRtDxgfzPrr5SV9zc4uoxc7VlCpSj8jRVSj6TiwWZANJbTC5aVR+
	 DUXh4nh5/HAKq/n3i+Wl3paDVpa54GZreDCl8EaShJ7YjPFJwrBBy4f1YHcbnQ7lFsfLD
	 wiII9sbR9Tr9uRDqvglu3W9fV3Vzo95jv1qBNt7AXGm6KfLO47voVeGjOIEfiDWJL7ZE1
	 S7ntLzzRVQCxW84WgOVyxKUk/ws69hcePDMSA/yEdmkO5ccL0HOyUQI9ulcpH/MeqOD/C
	 YCpaU1PWi7Eo40xhgZNry1mA/LqmcYhrZZVUbPO6mn0QppXpAOhB0wT9L051AcqSlfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649099;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xw0h1oXF+IdxuGeEVC1dDUVCNO6MFNtwvEC8JvSwzJ0=;
	b=G9XGfRXcs5/OMS4R5NQUzkinNJAONYDblmLuMjOI1zWqHkpxsrz8+RxTNSeFPJ4hk8a4
	 +TfsTQ+bE6CRM07VpZDa3nUqObgnyXL9wmuEmt1dS8kM7El0Y7gyrZVytOiWMKbH2GpoR
	 kwAtxfgTXZIKjLwZA1z7HB7vfXOUWKBdS4KqJZfzuu7ue+XSobVkgNI8A6k2n47kUk5Ny
	 6F/C62Ng2rJRWFjAfIUwUydfO8h1KnQNwS4lBlf9nT/Kyxc6gmrm/MbhIHl5M7OH+3A3F
	 qZxGK/jHzqgVo77XNbLFfF4YpzNWbNyORdWgiZlqdn7/Mp0R7eB9kOQd/cnf/QHz4fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icVCMsfe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81BF606A31D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 13:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icVCMsfe
Received: by smtp.kernel.org (Postfix)
	id AAB0E1F00A1E; Mon,  7 Dec 2026 13:11:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0987F1F00A17;
	Mon,  7 Dec 2026 13:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649099;
	bh=xw0h1oXF+IdxuGeEVC1dDUVCNO6MFNtwvEC8JvSwzJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=icVCMsfenflGA33p/hQ/ImXjCWmDKm+m4qowjg4BQ4NXFrheYfgJB6QolHMzGyWfg
	 /v6P7V1uwUQohR3kQ7tsidY+Qku9GlOjhFKXDwZmNr1kgM5wxHkVWrNVYncE3oUN2x
	 AGv+z4A3ar94iOcqfSBBvntYOBMTvWZWCkMXoOatPqyqzaFkROgArvdaU2lUJKXP/I
	 D3x0eoDv5hyhQvI7d6OtltWNANk3+b2lao9Sy3Sxb9Dq3yEwRvcsKVA0qCM+PRonNH
	 PBLkNsRdrwjCMir9UuRHHnBVYkFP+jTUS0sEFiHfX1/0+f9jC8XyqxL6Wx96EgrNVz
	 JtYQv0O9Z2icQ==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 7/7] arm64: tegra: Default configuration changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:18 +0100
Message-ID: <20261207131120.1407443-7-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207131120.1407443-1-thierry.reding@kernel.org>
References: <20261207131120.1407443-1-thierry.reding@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

From: Thierry Reding <thierry.reding@gmail.com>

Hi ARM SoC maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-arm64-defconfig

for you to fetch changes up to a2101b64218a2c7b17f6bdf79e2e23730e5a1244:

  arm64: defconfig: Enable DWMAC_DWC_QOS_ETH as module (2026-11-17 13:45:59 +0100)

Thanks,
Thierry

----------------------------------------------------------------
arm64: tegra: Default configuration changes for v7.5-rc1

This enables the DWMAC DWC QOS Ethernet driver as a module, which is
needed for network support on Jetson TX2 and Jetson AGX Xavier.

----------------------------------------------------------------
Mikko Perttunen (1):
      arm64: defconfig: Enable DWMAC_DWC_QOS_ETH as module

 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)
