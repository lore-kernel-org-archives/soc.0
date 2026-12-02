Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219700;
	b=ALJQsYane8KDjuW1vAqMcsWAAjaQMe/fjeW+DLJ5oD2nZhZo0pRZUvKr4Fpbnp/RclgR
	 HPNuYL5mUl6newc47xB6tVE1rsd8W1PLeiT55mb1JUfuXcsgkk06tU1/uJT7SXmx2jI+r
	 fhznYpg/tu7twtgaxhaMrVST5/muud8GZ5Rbils6K3NKywU7zVvlHc89kfHF9vlsa1Its
	 6QgPq8M1Lq5NNDRYq/1BRsiBHHTx8k7kwvPgoFTVz+bLg4ZTLetosmXsVOnjjpSR2YmoU
	 O6XpxJhGJTmnDCWER1txGGu505Z8v3nZSzHN3ZkMKqS2SI/VFzUsPIlvEvzddXVQIdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219700;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DBoP0jf8mkJMitb2LXFObdMn+d56t+RaE4JI1K59VGU=;
	b=XQ3QdjeMSDJAEebEjN0KiUZWGTVxA7mTE0bjJhkuPRjCkKegBEiad8YqsBwqsmElNo/j
	 eVEZ/ig0roBpXKIfZVCsoFCYJrVZF3HoqXOe2O1nI7uZjyez9qm+EOR25nROeaOY38Y98
	 zuvBVqNxB6EPPTzKaKw8g19E1f7ldW87Pl7Nvgf27WGvo6cE8IMORHWUi5f/mKPvAgo49
	 ERiU7FmCvXfGNqrhKjwmaHachH9JDy63JJgBYXeNOzwc87eDTwS7rY7E6anxLIuQqqcgR
	 TNYN7SeDlwp8EJEMmc5sngsRpDbUCCX8sETDyIlalQ9llYiHzGEOdH5nndBU6G/Rt1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgULqpyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E3A606A329
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 13:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgULqpyS
Received: by smtp.kernel.org (Postfix)
	id E44611F000C1; Wed,  2 Dec 2026 13:54:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2CD1F00924;
	Wed,  2 Dec 2026 13:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219699;
	bh=DBoP0jf8mkJMitb2LXFObdMn+d56t+RaE4JI1K59VGU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QgULqpySmajbK06xx4AjVjhIuguuV4JkWRvFK4P54bf6ZoOFPq+4ghTpiQGxkfK0m
	 6RB/cDG1VuipTLyiIq5fv2Bg6Jh2rgOqchTONhijqZ+pt/J2REJ8qKY/IfFZBqYJfY
	 Xu3AC0WdIi/qdj/3SidvgAmZ9KNXoC9IyOmODNu0e7OzDPXx65Ve4K2qbHxZT+var1
	 BMpY+IZ2euSGOjceysa/UERDEQAauYZGSzQtbhe4bNJtPBAGCeuO8f2JwhxVHud/jJ
	 VT/XrRSZDTi6PFsKwM+9D0CHzr6+QFbPZTIYoSS3GdD/V5mtY8yRkHHEdcQD0LeYsb
	 Ck3C6uDgun5Rg==
Date: Wed, 2 Dec 2026 14:54:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: arm@kernel.org, soc@kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Waqar Hameed <waqar.hameed@axis.com>, 
	Hardeep Sharma <hardeep.sharma@oss.qualcomm.com>
Subject: Re: [GIT PULL] Qualcomm Arm32 DeviceTree updates for v7.5
Message-ID: <20261202-feathered-merry-camel-adcc2e@quoll>
References: <20261126203922.14074-1-andersson@kernel.org>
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
In-Reply-To: <20261126203922.14074-1-andersson@kernel.org>

On Thu, Nov 26, 2026 at 09:39:21PM +0100, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm32-for-7.5
> 
> for you to fetch changes up to ae2005cea2e4f84692268e54199bb03f5c6f4558:
> 
>   arm: dts: qcom: sdx65: Align multiple property data (2026-11-07 16:00:03 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm Arm32 DeviceTree updates for v7.5
> 
> Add initial DeviceTree support for the Qualcomm Kuno SoC and Kuno IDP,
> including the CPU, clocks, power domains, interconnect, pin controller,
> shared memory and UART console.
> 
> Clean up formatting across Qualcomm Arm32 SoC, board and PMIC DeviceTrees.
> 
> ----------------------------------------------------------------

Thanks, applied

Best regards,
Krzysztof

