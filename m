Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219363;
	b=X+7Fk10E1QWuexY3uDM11t85HIptMrUAeL6xPVX1rhEl4kIYdERzpsLh0jO1I3Dalzgp
	 qObeopfujXJuCNnp/Nz5HmJMsvzB3/52mtHq+8MkUvg5bsiF90d1BCmM97I7rOF8lhkUJ
	 cMhYaD9f+0KvTc47UH7KYrpd+Qoj5zmfrg4W+D8xWruc4Dm3ANYy2TEBxYL9ZKyaO5kkj
	 v+Vl5ieBSqS+P7f20nckBFw0POYu37shVgsPI5Plge+NUWoBN2WArSp/4B5YngcNjuss5
	 iWe9K5bIu0Eq9puoewF9SnCafVSUp1N9FNrQqYkhLpwAihUFv0HSE3vJYd1nyXqCkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219363;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qUGyWp5o9A2X20xxzA/KCC2OT3fw06RvuaAijO4tv/4=;
	b=4iWWc3jjZx5i5y8H6ki2yeiybtNSfwg8iVgyatRgwcOAZQlNpz5l5aZHk8x6Xc6qn7Lk
	 vgLmnbk7e8kmAdTAo7NUnWT+5GW5VPLKXkj/6aaP27370mf4JEyiuMf8N9w781R3WIVVY
	 ETwprVgey6y32TSF5iiQN7GBQHamkAm6GOeyVzQoz02p7s92SuiRTKqE4OVyHIfVYVtoJ
	 Y1/q8+x4uH34X8aIFXB28VBfMsx4wz9xzg+TVN//28s68woNvJpFecvIjUH2TV82XDyqF
	 S8LdMexlzijKmQ9WWZrFLpOm9Iuh4w5RGcMXXnhay65ykPXLW9qBkL7XxwsDzpeh7AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU1gIK7f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488ED606A323
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 13:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU1gIK7f
Received: by smtp.kernel.org (Postfix)
	id ED8D41F0092B; Wed,  2 Dec 2026 13:49:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08EE01F00899;
	Wed,  2 Dec 2026 13:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219362;
	bh=qUGyWp5o9A2X20xxzA/KCC2OT3fw06RvuaAijO4tv/4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VU1gIK7fl+EyRjoGY8HQvfyW6cqZxBFJ/BedBOJ12rMbpikEqjqmOX4AuY/1KtOGa
	 /zsAKHTmlRJfYzR6vLv0Ik1JzaGXc8NaYd6ZyDHIVLjQJVHxniTY2CRTnK0oGoOmGU
	 IKjAlUpsZudYQZ5VCKKqZuBkDue1O7nnYtH371XYty5bJuR5yPg+WYCrXDrxW9sLLm
	 jVpGpX7TzMO3QXssvIHbcFKPzHznZ5BXT9G+e0J6D4P0qoCvRRZQta7PYh5DLRHgmy
	 sdSA4JfzqSDK4HE02cMwmFbjvza+XGxvs1FisQeVFnOJMAJ90CfqzutyekBCw5kJr2
	 MtoTX8e/habpg==
Date: Wed, 2 Dec 2026 14:49:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: arm@kernel.org, soc@kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>, Sarannya S <sarannya.s@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Richard Acayan <mailingradian@gmail.com>, 
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>, 
	=?utf-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>, Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>, 
	Ishu Brar <patches@brar.si>, Jason Pettit <jason.pettit@oss.qualcomm.com>, 
	Kaipeng Zeng <kaipeng94@gmail.com>, Kenneth Kabogo <kennethkabogo2@gmail.com>, 
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>, Pan Chuang <panchuang@vivo.com>, 
	Tony Truong <tony.truong@oss.qualcomm.com>
Subject: Re: [GIT PULL] Qualcomm driver updates for v7.5
Message-ID: <20261202-prudent-strong-mastodon-1be24a@quoll>
References: <20261126202454.12588-1-andersson@kernel.org>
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
In-Reply-To: <20261126202454.12588-1-andersson@kernel.org>

On Thu, Nov 26, 2026 at 09:24:52PM +0100, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-drivers-for-7.5
> 
> for you to fetch changes up to 5389b53f69b93a8c642c81ee08ad6654a6ed10a2:
> 
>   firmware: qcom: Allow QSEECOM on ASUS Ascent QN10 (2026-11-16 19:46:05 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm driver updates for v7.5
> 
> Add protection domain mappings for Shikra and SM6125, CPU frequency
> support for QCF3211 and IPQ5211, and SoC IDs for the IPQ5210 family.
> Add IPQ9650 LLCC and SM7250 UBWC configurations, and match the PMIC
> charger log on SoCCP.
> 
> Allow QSEECOM on the ASUS Ascent QN10, Acer Swift Go Pro AI, HP
> OmniBook Ultra 14-kg0xxx, Surface Laptop 8th Edition and Mahua QCB.
> 
> Fix SMP2P bounds checks and IRQ domain removal, APR packet validation
> and GPR port lifetime, and PMIC GLINK altmode work item lifetime. Fix
> command DB probe ordering, an MDT segment name overflow and PAS-TEE
> resource table handling. Validate SMEM private entries and skip
> unsupported multi-remote-host partitions.
> 
> Avoid clobbering SPM control registers and correct the SDM660 silver
> L2 AVS value. Make PAS metadata retention explicit and streamline GENI
> transfer mode selection.
> 
> Describe the ASUS Zenbook A14 and A16 embedded controllers, add the
> SDM670 AOSS compatible, and allow sleepstate entries in the SMP2P
> binding.
> 
> ----------------------------------------------------------------

Thanks, applied

Best regards,
Krzysztof

