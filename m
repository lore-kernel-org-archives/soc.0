Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145553;
	b=1HmtYcbtwg2RMmrEDcdLhxVIaDbUiZzbznpZ4MgCySqnSZul3DD6L6hrD5bgJWst3ctZ
	 +CrleiNxFUPXohXUXfQD+Ivp+sH5QRz1CSyxVe++8VVFXMO4omecPsbwPX4mUW0F0FsDg
	 XQjqtvF+BhOek+qDnigtT6z+7Ei+WWYgoAk36t51oOfBvQ/EdtsZ1O1kxzmrE2u6fNdI8
	 3GPsZuvRsRdrkGImOaoZdkKBRCtbgqsO8dJR3xTJw34pFAMxYgt3BUF4XlXUTWxEjKLTm
	 TaAjZdJYuMc4QKXoRQXv2Eq+OoZZ8RCowUf6AxOlBGCeOIgs/QWOyE2A3WLAbrJ0KQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145553;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=hP7ElMZLClsMTIrc6tDv1cuHS1fvArJobOtxUQR6gRc=;
	b=dte4xo8zByGO2SfH1BeJihvjaTwylS084P2cJqMYUo8yV/Hc6OroX3jyCBTHkbI6E7nz
	 pqkkotWkETIMriXgDsPMnkWfI0+j7CvV1tQhdi5fp1nDVbzN2Gqlq0gHqm9OBKQ7PB8Sy
	 DqdG5dVCcc92UjKKNkDsOs6i9bf4NLpIOrVwCJqXPzY2Kew6Ou4QVLKCGvnb0sJL/1671
	 +kmBwz0ME+A4nIFD2Ib0QfZ9NmK4295jOY4bj8W2FHPbg0fJBrI6DpvlwYUDrQnw6sQLY
	 DhNabJi4sQ1vbm04boDhu03sK1Sl2n3iD5l2IysSO9mbLF1ZqDtq++p74UMdYHOeo3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgCUiQWh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BAE606A320
	for <soc@lists.linux.dev>; Tue,  1 Dec 2026 17:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgCUiQWh
Received: by smtp.kernel.org (Postfix)
	id E839B1F00893; Tue,  1 Dec 2026 17:19:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 323E11F000C1;
	Tue,  1 Dec 2026 17:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145552;
	bh=hP7ElMZLClsMTIrc6tDv1cuHS1fvArJobOtxUQR6gRc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GgCUiQWhXYIzu527o49HQYghSTVzs6/fa5B6sLM5fJP88VprWEEWCbAat4iAAFDRs
	 7C2MvSG0FnIO231qiqVlK7AMIH/qHhvY1YlC3w0oLaGNPUMH2vONht7qIoJbgFrBcc
	 HzV+5AQVYV/INDjEy8whNJcMgDbUo+5sUDa2N0xQt9H8gJ4UtdWQ+Gyl3SO7FuoKtL
	 oxi4ZXTraNcdnJLnD9YS7xhHHN0h7rwUg/XmRJaXuT1XA3jdwhYX1V7RZWROIeGbPk
	 YADJ4EmUt3hYEyOa9WcR82faFK5XaDrYmxrS1E9syEn98IvNiypl3ImHwcIfEGcQFi
	 wKWD1Aun4UqNA==
Date: Tue, 1 Dec 2026 12:19:05 -0500
From: Brian Masney <masneyb@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: arm-soc <arm@kernel.org>, soc <soc@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com
Subject: Re: [GIT PULL] MediaTek clock updates for v7.5
Message-ID: <aw8BiYpza6qFOMVI@x1g10>
References: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
 <20261201100951.13041-3-angelogioacchino.delregno@collabora.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201100951.13041-3-angelogioacchino.delregno@collabora.com>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Tue, Dec 01, 2026 at 11:09:47AM +0100, AngeloGioacchino Del Regno wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-clk-for-v7.5
> 
> for you to fetch changes up to 5d53d592261055d6801c2b825116543cccaa5cd5:
> 
>   clk: mediatek: mt8173-mfgtop: do not use the clk API from power_on (2026-11-17 12:49:07 +0100)
> 
> ----------------------------------------------------------------
> MediaTek clock drivers updates
> 
> This adds support for new SoCs, performs some fixes and also
> contains the continuation (from community people, to whom goes
> a big kudos!) of a restructuring of all MediaTek clock drivers
> that I started way too much time ago.
> 
> In particular:
> - Reordering and grouping of dt-bindings for MT8186/88/92/95
>   clock drivers
> - Fixes for the PLL Frequency Hopper Control (FHCTL) masks in
>   MT6795 Helio X10 and MT8173 SoCs
> - Fixes for clock identifiers mismatch on MT6797, MT6779, MT8167,
>   MT8173, MT8516 and MT8196
> - Clock mux source fix for the MT7981 eMMC/SD clock
> - Fixes for memory leak on clock module removal for various SoCs
> - General sanitization
> 
> And also:
> - Addition of support for PLL and CPU-Mux in MediaTek SoC common
>   probe/remove clock drivers helpers
> - Migration of MT2701/12, MT6735/79/95/97, MT7622/81/86/88,
>   MT8135/67, MT8173/83/88 and MT8516 to the common "simple probe"
>   mechanism, providing a big cleanup and code size reduction for
>   all of those, as they don't have own probe functions anymore
>   as they are now fully using just the probe helpers.
>   Big kudos again to the community!
> - Addition of MediaTek MT8189 system/main clocks

Pulled into clk-next

Brian
