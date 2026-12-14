Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245493;
	b=NPn8VoyxLfIv82xhs8rRfF4PltDZSK4RckAYwIegFnySvwmBgY0itmqCht8JSXIZL3iR
	 LX1/9BKAoSXBnc8W+UXxZboTMuMhJ/SzvF26LnLuOydJzUMoKFzqOYi6lITvmK3AO9jZN
	 KH4p30tQpHcPYmDJBrbhgFGGJ5voQmcYsjh+uywtXsp8rajS+ab4ec9nqDIyOu5Qmm9d4
	 i0FQxSMp2lWpCyscFXVcAEHUhW0HkTeAb7fbIZODkEzmE1VoaMU5bAc3ProhpXYF6qze+
	 VSoAjtIrH6uLcSvOOxjrzuViduHxxxPAYlWRolsa2qihSUs94O0MT21Gd7kDaNvN42g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245493;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IeDxtMBaK/6GvwjPZeMkGlS+NT2VL0MhBj/ZS4RMqKU=;
	b=mePqOppN7Upp/tcP2tCYItZcl44MM0ANoPR1T9LHpTKH66/xGUspzcGh311E/gZPBM3Q
	 MxPxy6La4etQ45j5fGkWGIS5X7CHIxKRd06zpPk63gfHPKFnUFhMa7Wsqs8mEs2JCvh1A
	 N8ZThRxNKs99J84ND0rYaAN34xD4aqNBvkI1DzYwhFi/FUXarTMfloYd3ay6ugjV+lanl
	 JCK5mxhjbFEayK7mhAERXq/APTw2F8gyE/gEmeqIoEriCby4zCY36kXs2x//lg2x8xeRj
	 jwoMHZROuADBVDBkYsZui06Ux9idQa9gh3uXnl7f3uPNh0jGRKWX74XY7/w+51NzZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bS78dM5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850D4606A32C
	for <soc@lists.linux.dev>; Mon, 14 Dec 2026 10:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bS78dM5n
Received: by smtp.kernel.org (Postfix)
	id 2E4B21F00936; Mon, 14 Dec 2026 10:51:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA7F1F01563;
	Mon, 14 Dec 2026 10:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245493;
	bh=IeDxtMBaK/6GvwjPZeMkGlS+NT2VL0MhBj/ZS4RMqKU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bS78dM5n5K5OVThBhIsvr/muKm3lYG3WjELR14tutj6DqdlWCV+OUoiXitqlOWo8G
	 dVpVDE5VaHg6vH/eL2u4PDhY3rX6WagpVX2ytenIA+3vBpGpHnERYQFNNS8aTgGVzb
	 3FDlGLyvIm0l7fptlXqzA+GKC7trBoTcNHkmGrMvTV+F2UVFQSg8WyH+8vO0eZXqVv
	 RZ+RqpvaroEu19DmbErf3wuY2ijBlp6fje4EXPxfVXzJtzYFSy769XUKPvVCiHNHMK
	 rd8kheXXaZWV0Efd+5ukl32Zyb2RG9qhIHNcZ8VwhIWnEzvpJGV7yrlKmObw6VZH34
	 jogwr5Nufrh/A==
Date: Mon, 14 Dec 2026 11:51:29 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: soc@kernel.org, Frank.Li@nxp.com, kernel@pengutronix.de, 
	imx@lists.linux.dev, alice.guo@nxp.com, B.Hahn@phytec.de, 
	dario.binacchi@amarulasolutions.com, ddrake@baylibre.com, eberhard.stoll@kontron.de, 
	ernest.vanhoecke@toradex.com, francesco.dolcini@toradex.com, frieder.schrempf@kontron.de, 
	jjc@jclark.com, kaiwen.zhang@cn.bosch.com, krzysztof.kozlowski@oss.qualcomm.com, 
	laurentiu.mihalcea@nxp.com, leonardo.costa@toradex.com, marex@nabladev.com, 
	Markus.Niebel@ew.tq-group.com, maz@kernel.org, peng.fan@nxp.com, qijian.guo@nxp.com, 
	rhi@pengutronix.de, shengjiu.wang@nxp.com, sherry.sun@nxp.com, 
	stefano.r@variscite.com, vjardin@free.fr, wahrenst@gmx.net, wei.fang@nxp.com, 
	y.moog@phytec.de
Subject: Re: [GIT PULL] arm64: dts: freescale: updates for v7.5 part1
Message-ID: <20261214-glossy-metal-macaw-046ac0@quoll>
References: <20261127153423.3367187-1-Frank.Li@oss.nxp.com>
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
In-Reply-To: <20261127153423.3367187-1-Frank.Li@oss.nxp.com>

On Fri, Nov 27, 2026 at 10:34:15AM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank.Li@nxp.com
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-dt64-7.5-part1
> 
> for you to fetch changes up to 703836f46e57f515e81fd6da4dfa1f1cb0563d76:
> 
>   arm64: dts: imx8mp-icore: add Engicam C.TOUCH 2.0 LVDS display overlay (2026-11-25 10:23:01 -0500)
> 
> ----------------------------------------------------------------

Thanks, applied

Best regards,
Krzysztof

