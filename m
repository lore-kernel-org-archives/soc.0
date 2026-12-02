Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219911;
	b=ic1pweSVHkPtQNq82UVKfP94EIdo/eLK2si83hu6G51ZGBL22wevwI1Yr5L80td+3Nf2
	 tIiBKvH8Rf+ywOm77gQndj44X56RyWrL7GGgduBxvdDPJkKZRFad+CZMLkod4saWffldt
	 FOX5Lop9k3mgTD6FaY4zkyWRGkZQQPJMz6KQeoIuu9+sUg20szzIXtV1RS5SDafzSCN/u
	 cqfXiHi4wnFhPMVZg1arVWKdKYM3UBrg/VCJ6H1KKh1ChexVPsL9ZDdCc9XpXZ/xBLIVa
	 ehJPikeJlc4Fi/lfReZM++YdPz5dfnF4wkZnQo1HQc9NtE6vZbudaGDz34vbWXWvs2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219911;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ce2T91yYmEZrqre7ItB7IxEY4nj4cwyc0jFuHKAzgZk=;
	b=VDbDIMkn5Cb60D143zr4EX7+SSDnX1U0FeVt4cTWPPy0GrI89NnJEP1AMmx618TxZLKq
	 OkI/1/+TDCHozNDUAG7XkuW5C/KeuIzJg/jCq/LhOtBC7n1mYJJNrKJ6YZYPjn48W9arJ
	 nGcMq98GxAZMe6Kyc7eTQH6srg971mbxDRTnMEH97OhzRbANw4Ij4IgGwm6s8SlJdS4ay
	 Q9nj13Jfdpw8vdzBZbmpaIiZ/gm+scVaMfRfYoyHO+1uuX08NcW7CR91wtPFkFmfuWEJH
	 ySnmFCrmjAsVbgh9qDHgJO/j6ilOfBl5VN+6zi5521jY7ABsPm/NWhXCHIvqnxsMhAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIGpaYff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE82606A322
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 13:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIGpaYff
Received: by smtp.kernel.org (Postfix)
	id 5EF551F0089C; Wed,  2 Dec 2026 13:58:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2388B1F00896;
	Wed,  2 Dec 2026 13:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219911;
	bh=ce2T91yYmEZrqre7ItB7IxEY4nj4cwyc0jFuHKAzgZk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PIGpaYff5oI8rldgYbhQAdcHnyCsxYZea/W3cbH/O0Jb7ojgbCFOuD2ohsb4wisSd
	 keVFyeHO7JIR4M6pL6uN0c1KsV4zCJzzngqZDruJZJHlboieIDLee7s5WDstioPky4
	 MmB7NroQiygM2sdTrTDqMUw4uLCaBpq/M5+V11aCVT1o0m0aQ1onGfuYxrBOR450IU
	 /DOXCCoZJt7LhRoyHXXX6NoSm7lcLpJCWVFaeIJTymhIWot4br3VLjtpW+Si5tW6LY
	 litTrlF2UCb/B2pA2tgauxhycy2dqB6FpYipC/JOPATt0qn0rXynG1nijy+tLsxoKN
	 2Jch+mM3Hk0vw==
Date: Wed, 2 Dec 2026 14:58:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: arm@kernel.org, soc@kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Arpit Saini <arpit.saini@oss.qualcomm.com>, Luca Weiss <luca.weiss@fairphone.com>, 
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>, Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>, 
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: Re: [GIT PULL] Qualcomm Arm64 defconfig updates for v7.5
Message-ID: <20261202-optimal-pastel-ringtail-facd8f@quoll>
References: <20261126204315.15005-1-andersson@kernel.org>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126204315.15005-1-andersson@kernel.org>

On Thu, Nov 26, 2026 at 09:43:14PM +0100, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-defconfig-for-7.5
> 
> for you to fetch changes up to 1ff72de9902a955b8446bba2c56942028c1425ea:
> 
>   arm64: defconfig: Enable Novatek NT37705 panel (2026-11-16 17:44:40 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm Arm64 defconfig updates for v7.5
> 
> Enable the ILI7807S panel driver for Shikra CQM and CQS EVK boards and
> the NT37705 panel driver for Fairphone (Gen. 6).
> 
> Enable the PM4125 audio codec for Arduino Uno Q and Shikra boards, and
> the WSA885X amplifier driver for Shikra boards. Enable the Hawi LPASS
> LPI pinctrl driver for Hawi and Maili platforms.
> 
> Drop redundant Qualcomm SoC and interconnect entries covered by Kconfig
> defaults from the ARM and arm64 defconfigs.
> 

Thanks, applied

Best regards,
Krzysztof

