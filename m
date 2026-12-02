Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218836;
	b=a3sw2FvPYFxBjU+AMfD9aaoLt8W0eaoSQxT6rsOGLO6GVxd80+xwtHJQAFLLpfI8EaPp
	 dkYrKCz65K5QJW8O6ZozeMKbns0khMz1YGEcJW7DswzP4uK2obJLT9BshcnkawH8UQDtT
	 4HDJYqkyT/qkyEXviins7RS8Lf30qGiX6KtppyqfRCeOY9h6jk/lYLxuJMiJ5KhCxT97D
	 +QIFEC+vifSR4TUlOl+CkB913wWXh+gABJfHFm9p8KHzTfRIHnxr1ayfjen2M5VaFQG2Z
	 LGyk2ZOIf8iVbYvgaOGWmcB1dqRvoy+IKlLeACbAlPhC5RPVUgSbILwckLVQ8kZm1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218836;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Am36MSsX8gMNybremiGsYc5XyBpRlEg1TDPMD6eq+QI=;
	b=SXxQuYLwaUN8klpfjL1ItdhsElT/pZkdyhdnrWsGkCNEtkTEh3DDIJKu91vA0qxi0Fxe
	 Rhau2CeAsizjgV3zm0mecU1tGFd3gAVwp+Z7GTLwL8oynpWWljKd3X9FBnivqJMNjivFL
	 1ZfKPn7E0LPo8F84Pvn/UZHgKqeV7+dqg7IvYPdfwsy3JOsxmdMGWEGe9L8+NiTW3nVuc
	 8ShuXk9ArXKZZQ3h5vzU/5IXxHw4R1S9CN9UV3SHyV2ovXBStsKhPSgR91MpG2Sms6rT9
	 xT83ot2sQiY0d0Epyf/lOusxF4t0IFmDEksZTbia+DQWzokTa7n/Ce+7qUKQLlmQVHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqYOXsfy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CBB606A31A
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 13:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqYOXsfy
Received: by smtp.kernel.org (Postfix)
	id B00771F0089B; Wed,  2 Dec 2026 13:40:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 153251F0089A;
	Wed,  2 Dec 2026 13:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218835;
	bh=Am36MSsX8gMNybremiGsYc5XyBpRlEg1TDPMD6eq+QI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dqYOXsfyCF8BBiDCgO8HtnTfP03Gbe7+/ILN+t/4CB14T2Ghx93/qbPsE2gtXuKQL
	 WcYmuwGlz9LW1NGJuABOEPM4YmIOf74pELpjLM0NDCS83JT0Tf+3PW7e97oyD2ZALn
	 imrX+QxQMdtAk3qXHjE6WekvZ4BogtPdHvL7cpwDHHgFTjQ6Zj4TKcufnCgTEAeWlq
	 cNuBGbjPGjzvty8ccX3UlyWAAGwhxq9C5PRE8oKAi6ogftHunWgKo/Kmr768/Bcdeg
	 Mx4PaDA4L71snKFKh4MWDRamJ7O58JaJJWWjM86VhgyUsuBg9gjIbyavZv73+HplKx
	 Ay8Jf66xSd9BQ==
Date: Wed, 2 Dec 2026 14:40:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: soc@kernel.org, Frank.Li@nxp.com, kernel@pengutronix.de, 
	imx@lists.linux.dev, jaidevshastri@vt.edu, ustc.gu@gmail.com, vulab@iscas.ac.cn
Subject: Re: [GIT PULL] drivers: imx: updates for v7.5
Message-ID: <20261202-slim-skink-of-support-a21fa2@quoll>
References: <20261125171832.3067690-1-Frank.Li@oss.nxp.com>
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
In-Reply-To: <20261125171832.3067690-1-Frank.Li@oss.nxp.com>

On Wed, Nov 25, 2026 at 12:18:29PM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank.Li@nxp.com
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-drivers-7.5
> 
> for you to fetch changes up to 398d92968e2c35be7788df3885ab6bd885b0b6ab:
> 
>   soc: imx8m: unregister the soc and cpufreq devices if action setup fails (2026-11-19 16:19:04 -0500)
> 
> ----------------------------------------------------------------
> drivers: imx: updates for v7.5
> 
> Fixes:
> - soc: imx8m: unregister the soc and cpufreq devices if action setup fails
> - soc: imx8m: fix clock reference leak in imx8m_soc_prepare()
> - firmware: imx: sm: publish the protocol handle after the ops pointer
> - firmware: imx: scu: publish the SCU IPC handles with release semantics
> 

Thanks, applied

Best regards,
Krzysztof

