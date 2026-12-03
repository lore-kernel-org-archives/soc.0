Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286893;
	b=Wp46g8S8U61yrNzPAlP5CWuP9VwIQHzhybPn28I4mgn22/WWOwzUh3HHlF+ixAGpPjm9
	 ue1g1H7dzIemDFPF6AXNuO2wjrJ09xsU5eOng1omNXX5orKiG/hNQaEc3quQw+ym+fFtn
	 ndwP4rfqL6JNnlQP8LXGN8xUGdPFlPmrL/EK+JgRbUcmk9CQU68L+VtlVATxdxT3FXNg4
	 SCLre7kE3f0BJn4u8oFL8qN67QkAguQopC5AbcShcsJN2BkWC+f3pmTIRcliePaHbMMQ6
	 rFCg9ZPG0O5CfcWpZdvxXhhU9bkassDiYE1h+f0UxP+TzMSFrRkmereIIDGpErxgVdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286893;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=;
	b=gZsgrOU2st8Mjh/N36UgH9KsgQh8c0sXI64wj+Mce7PuRL0umBzDvJscHtAqPr87McPt
	 nQMCqoEZJQXHy6RdcRf7p+ckukilEBeufUyyRoVOIG9kStSsqxwIR8BpJQygIq5MOsSn4
	 u5kFzhXTB9mNcBgFYwqeA9qR5ZP2EkeugHa58es/k4ZVeJmode+YgUw8eIHhFs61+++dX
	 5ekP6+0aflmGiy9Re/SFOyOoxzQmC8u+QM3m/0X/ZNZzH+t8A2kaLBd3vSVkUVTiNng88
	 tlLpvPbF+OKgGRTamkYbtY10VeVS4kcMCSe6p7RrjE6FzqN5YTD8XMcqDnVSVj5L7bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dpFA7/2v";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JB3EVQjA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A9C606A330
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 08:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpFA7/2v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JB3EVQjA
Received: by smtp.kernel.org (Postfix)
	id CA1501F000C1; Thu,  3 Dec 2026 08:34:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796286893;
	b=GVnbueVUe9/XjKijHWJpJx1EI9VU5NdOVrfWcdvYKT1vxv/rGpzjwe5hlaPTnxJhCW1K
	 iBbbyY5DRifO7IsssWvUG4fVEOEwwfDVVAA7R/1QPepAGDzbTkeyIHilatQ5ZrK0KpLea
	 Si9dFW7kevtrG271ciOKkNJ9N75gx1SyO8TOOX3umwiwKGZRWcLASYTwktXCOWnqyEdlj
	 gOXkAS2DGQvz9NJYjw6pDzxEl7MRZZPmnAWVFx6vRtOPjIJO07U93YdiGsC0DGPj9Tz4q
	 n2fQ0Qg3ldWTq/elN6Bd1QpZh8J+Ca9knkDYAW8mOe1PBAdXyn4gZ1BwYqPniolb5lA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796286893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=;
	b=KZl0Xb90tanUd2j6MeYa/0+cOD7bw0gTkWulXM359Xt/96E5R9Kj1aS06/oGqgiz93Ja
	 LO8/7yfUU0av2IgGy00HedILop5AhhizzLzpqDi/zZ28yrKuB1Uplyx/WcWL2DLFrgY5q
	 jwnk1IaJZMbkwRkHYs5udvF5v0/lkCCZKLSaVRq9uF13cwv272FvCYezVpUQRr7papLc3
	 5Ugi7/UTeH6GsHSKHxxNK0f1rGM4qKk9I0YCWDaB4Tob58MPc6VGmGf/2sW86ag99eZPi
	 3F4fRhD0sK1lGejrbruUnsFQ3ZytA9nY/QKKc86hcgBf+w21yDdzM3/HroXyv7nJw9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dpFA7/2v";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JB3EVQjA;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7E9D1F00898
	for <soc@kernel.org>; Thu,  3 Dec 2026 08:34:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpFA7/2v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JB3EVQjA
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E7E9D1F00898
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36juYY4058541
	for <soc@kernel.org>; Thu, 3 Dec 2026 08:34:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=; b=dp
	FA7/2vUX5cprw2l/UH3JX45UHXlPlY0DsWZF5cdeatu46j/+WUMY7uhhWyi9dqnh
	Wzd9UygKos7zlP1g8AqHPzzibzTLZizmEaFCx1y+pxBrH13S71Dt+6spQGOOkCvG
	vew+3Fvn/g/BJD0LbkGszNnlpNb4XbxPaU/Z5lF7KrwozjO3VGPF0QwRG82mwJgI
	P1GOKh+v7+28dH+Hm0VHPdnGOWAdZQzsRJcYgHCzEKScM/WYZAy09qKh9GA2U7hT
	FU8gheh+ffCvlfYP+TUBeY5kX6TUn2NtJ/VOLuTCnJ2zHDYdV7AjnpoQtZAYIero
	Dum3/x+3iubkVsok7Ulw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqgm0b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <soc@kernel.org>; Thu, 03 Dec 2026 08:34:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so2077525185a.1
        for <soc@kernel.org>; Thu, 03 Dec 2026 00:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796286891; x=1796891691; darn=kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=;
        b=JB3EVQjANxNG5bQvDv9WNl7vdDsPBMGrdxkILuPy1BuAYuUfMwhXrQjBjQ4FlrRlVn
         WBVHtLVhxhQmQtlgsHUurzZyEqUZrOz4LlqzoY3aV7skqN4ISmpajz6uTKNf/oTthI3H
         Q+Shzq3dxPlFB19CoTC051ZCsDPVmD1cACZDU8ISn5u4UHJoVtKditiwj5SERnLoXnou
         QbOOrO4FMO70zAt+QwKZ+9rk4h2JemMhG52fIwL8VEkzurnwttiocDGiAAyomv69pfyX
         yEDsVl3VXPRmylg7dVvhSpuBf1Lrb5t0HMGWd6UTPlj5wV615Y0kv47VnExLMMFcXODF
         V6uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286891; x=1796891691;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=;
        b=Arf3fWJHKK3Xd+YyMiAqlo6ZtPcxPJEioyvrSyMWnUvz9pM1ynfeRhoXN28OXxxPSb
         k0LaLnr33tx3UJl8F9oTwLWs1oTOn6xK14IQ3FeV4znbvdoG1QA7DY7b/ejH8aqxtav1
         R8bxTRBosoboIVGzn/q/SShaeevZ8MpyNAq4UvH1u7UrTMx3ECkZQmciwCk+u0SnhnZH
         YlnnXyMX7uQJAG4zhzTsBgCeBLuEDeqrMImGHQ1zTnXFauL1frtiKN7hotwLvvE9SZpU
         QhprfshRQsbIePG6mW0TYex4G4M9rHfkpqOaTaB/WboA0dlRmaEUFcjw/NuCpSjAlQY2
         yXKw==
X-Forwarded-Encrypted: i=1; AL+hErGJN6VlVHL3Ps0eBZoVw9vGVdcY6uIUwJGyo9WFH6F0oNwpm6ATiJGIwHSnHbyNvZ/40Is=@kernel.org
X-Gm-Message-State: APuU4Z+XsvO0gpqKJNk78fqk7zIhGLXSfo7oMCyHK8/lcRTazNLznxnr
	9TWqiUVu8/KC+D663hmyY535oC6VSYu0LOpUqpTQ3IIDv3i4p8IRtaICIdTSTRFVxyQ5UKYuOu3
	MXAcbmopm5UzhM8t1PU+4F7VL8FPHSZzH9yCfwlW1/J46CDqI
X-Gm-Gg: AZFdTZd4FrbSLQKelMx7omNcMcrqt6T2iOlSxMRUcSJmPQfXguwaGDQ6DGk/OENwwOw
	j5tuit3DtB0qcgLev2lRVVaLFA1PxDUfa5ll1d2wIYjrR7eX2PqCO3Wd1WYAdluQ772JtWlVzXz
	65vcICM5Ocdi2XWzW+nsbQLLx2vivJX7eO4TULCYtxwQVXm96QrMJPreOD3tZMfzH/luN9iKd2S
	tFRTWKEXITnWhHgOIY93KskS6XTSgs1+fzA/F3fHzsFk8rq6SQroZ8ypJWn9etHi5C2FkXf9qZN
	rY6DHujmT07HInk9tqgOYyJH0Cdt+PUOfSG3htBzZROFGdTNVFTuDQ3thAlMdnPIBffz7qqgNoE
	ERH8Il28eFbc2306McEdGprSATrkIqBLBZnrhQu2ot2Ax3Tt03EOXhnwcQrB3tzqmx39eaFjLNH
	sb4i6XOtmThpIM5M/SPtlik4AzSYnwsDl7DuID/kX3dNUsKRV7GgzVrXbn8s18dsC66EmJNw86q
	R4=
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7420676785a.74.1796286891068;
        Thu, 03 Dec 2026 00:34:51 -0800 (PST)
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7420674585a.74.1796286890640;
        Thu, 03 Dec 2026 00:34:50 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc71524f7esm1263573a12.26.2026.12.03.00.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:34:49 -0800 (PST)
Date: Thu, 3 Dec 2026 09:34:47 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] TEE fix4 for v7.4
Message-ID: <20261203083447.GA135282@rayden>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX82hFwEn0v8An
 BDniIqVFme64eh5abWuNWfbuRyGOEIVSJICWrRwi8GRNxfbPSsCc4k3jxJAAjUNkMqVs2X2ds2I
 TBkUIsdGje5vFrEh6loewG82XXv8bqqzQ5xxaqJOvvlw+tePa8O8IJlWFyqCnBumiT7aYXIFrDK
 tvBRoX1VTwdeG13Sm4vpIpzbZNhqydZLP8huc+pRWYj0+EN4ZFe4e5S3abFOeUgP4SPx/aLVttz
 cEZrxbPUK/f0E7EPJcuRJvvo+Iwl8mqZUcnlsVt/EZVgZmU5bDScdH7o3PGuBNKRvLVnyMSW2Oe
 PLS/yn7xdF8HUjIb7EMan02bGIYVDO9QLwO5fwBqeI45LlCXoVEEMlsSvu9MQK1ThpoPpDvxKwo
 USQ3mdDVqP9B0t2qKwE101ZTHxg6Dnpq/XMbFDaO/yJjl49Wu6J3eYD188+xcyGMdvmo9WBJejn
 e+zmmuZ0gvFwYHB3c0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX9LqCwXu71mS1
 QnhgoJ9aYxHu7AT68HXcg4uvZGYIHULiHdRICCTdsnwXnKGDSc8jcx9dPs3C/GBu568jBTFAovK
 JgSjd/xSkFWHaBvhZpbNMbjTj+WrEIY=
X-Proofpoint-GUID: NqxCGHywU5Whosc1iePt4-yRFvARicPU
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1129ac cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: NqxCGHywU5Whosc1iePt4-yRFvARicPU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030033

Hello soc maintainers,

Please pull this small protected DMA memory fix for the TEE subsystem.
This has only been in linux-next for a couple of days.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/tee-fix4-for-v7.4

for you to fetch changes up to 6a03553ffeb58e618b8938b11f59b8c8729f278c:

  tee: shm: sync DMA memory for the device before it is lent (2026-12-01 14:25:17 +0100)

----------------------------------------------------------------
TEE: sync DMA memory for the device before it is lent

----------------------------------------------------------------
Tyler Baker (1):
      tee: shm: sync DMA memory for the device before it is lent

 drivers/tee/tee_shm.c | 3 +++
 1 file changed, 3 insertions(+)
