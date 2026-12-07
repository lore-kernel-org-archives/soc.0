Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649097;
	b=ADHI5vSbnL5dt0z01ZNJuy0hZX++hJvL0MwKS3f2TBALHa5IkHDQJP+EV6P2OR2KbQoq
	 8Ng69ivTtsvXUQNlpbz0MhWxuIR3CnB6n2haRKutQ+R24tjQYH8bg/Nt5eHtbGk62qSh4
	 1MeyD8pk0QVhKndGMC7MrKZr55Lgrg0vNGVudME+XdUAXQ6zJALKJ55eyTQmL5+dWDSwQ
	 ePRnHrLFt4pCFIvhU1yIjx18RyNAWCrkH0s9aECwdRL0BE9t4roo+COilbkxUaYnK93eC
	 c0nJiiquX5/0j/VlHKbJ3B6hLyJoV5d3bROQIrvRQ0LHgwYXluj6Ri3DUfBByLczdvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649097;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TTwXDEl3Y2i5WhdDyiVoQKzo1SYOCK/J8E3GrznBoMk=;
	b=0njNuM85gplvonjvrsgSYjkeE/lwFJbjVsla1G41JVWlEQ+cZyGQu2LcjRkvNXU8Ond2
	 EkR2qJe4QqCXybqoPOeJIQgP+XLGmBBDv2zzUr7EZw9jD9X7U0FeIukZ08ds9Cx0nGA3z
	 qU547wSSnm+91xFIaGF2NdsqcHo8qznJeE6VJQNAa96X7YsvfmM6W7fUH9pmkTjiXn6FX
	 CViBY6O4YfEfdYux3hv5BNaXDdfUimXPpRsBnrh5ddBVPaso6v6/XWcXIGR9Zs5YrzIa8
	 Twvb3J66Rwrnoyp2hWsdqmig8n1RgXUjGj2tYJznEpHOP6RAO1dItAwgnFK+EH8qQbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+dhkuAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF76606A31D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 13:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+dhkuAv
Received: by smtp.kernel.org (Postfix)
	id D4FBC1F0093B; Mon,  7 Dec 2026 13:11:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BCC1F00A11;
	Mon,  7 Dec 2026 13:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649096;
	bh=TTwXDEl3Y2i5WhdDyiVoQKzo1SYOCK/J8E3GrznBoMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T+dhkuAvLgtnjwZYbTXx7d/HHfHcLRub0jrhr76K9jR8avLMvw3OH+4UQokzv9iaL
	 HXyfHvD2oeOWSxSIPo4ba/J2kmn+9YnARBE8/uA2Y9y3HBtpoPCBp5kTv6J4EjTdBL
	 tKJyQ1nawFvImtiq8lcI6FMJxtFgwPFFdrTyCLxcv+t6ZcuscXew5A33jammFi/arW
	 JNuqrYsOAxKuVO5iJLdp7o7oEfA7ZBiYyL1ygrNXrv7DqBICnzOsq4SepDczsL2qds
	 PoJgzTz/vZ/gUrMH4w0s9akBbavutvznTVN7cWb2NXdaRmtukS4APmVU/Owgp0ig+1
	 iq1RPvCvhanlg==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 6/7] arm64: tegra: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:17 +0100
Message-ID: <20261207131120.1407443-6-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-arm64-dt

for you to fetch changes up to db88ac9ed4ef45e35b1868b35ea5faca4a6d073c:

  arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as ATS supported (2026-12-07 00:35:48 +0100)

Thanks,
Thierry

----------------------------------------------------------------
arm64: tegra: Changes for v7.5-rc1

Contains two changes that enable the integrated GPU on Tegra264.

----------------------------------------------------------------
Mikko Perttunen (2):
      arm64: tegra: Add node for the GB10B GPU on Tegra264
      arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as ATS supported

 arch/arm64/boot/dts/nvidia/tegra264.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)
