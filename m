Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795690199;
	b=FMFlGA0KODBofSxl0oiMGPSUrah5wa/ncd9TInKKr3HxYJjtkuERRguzs9ViiTx134IE
	 9hSBp/sT0a/oCI6wtUtVuv1990Lui0esf+V66ceMOnSoW4XKoOoog+prvUqYxjvhxJULg
	 FDxv3Rfjvg3wPSVCBP30qpFGbVRtVUHFDfsjDREZTVSjd8DKfVxxZMhQQKBI/Rv9Z3jOm
	 Dx0Ul3YdjBYClBb/RHirKCWHOWPQY8AxIdsL3wY1hhHki13JKPtqK0dRUGGJ9N4DcJxP/
	 20scaw7/XVEP6+B5CidyCUrjhVLlmUoUKbyhaJfgoOdAGYcRqqBKPbOSeqtblqDjv7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795690199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HKsMEH8dY6nrgiSxIOyCac2CumphTo4mC8nhOJyOu4Y=;
	b=vGrf1+84YW7OMVdnz2il7YiiBmIlY+/NHWIP3Dg/5BIxk+qdQxbXiV1PNNwFGSQS+fza
	 iP3XKLrCcyAgOsqJHKVcHxmGFNmDwPd+PUbG56u2Qa/N2cfamSYHVp46dwB+KllwGwUsj
	 H1I8HtfwvTxHrZTJmLIckGFfPlNhGKxPXO+i7OVEojdfUcTQapxhZAkUMQcfpmECiVru4
	 kxTLDkgDb1BNjLMMR/8J57+qcYCUlxN63V038JnTWbhrM7igLO6ouNngV92kf6POgt7Xu
	 3LqTObszzc4lBPInZKDfE0ZcteMQiOHGLI2BgcOnMwDXi3Wz55Htr368z9ZhExnAvIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icFuVbhW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB5B606A31E
	for <linux-hexagon@vger.kernel.org>; Thu, 26 Nov 2026 10:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB5B606A31E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icFuVbhW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso4566995e9.2
        for <linux-hexagon@vger.kernel.org>; Thu, 26 Nov 2026 02:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795690197; x=1796294997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKsMEH8dY6nrgiSxIOyCac2CumphTo4mC8nhOJyOu4Y=;
        b=icFuVbhW7SCowMEaY8foQXc6Ug6hI8KSnNsaFcg/6KdBJFOmddE8aDaHxZpRDhlF5d
         pdCyiKoeaYhqNvnn2OYZU6PxTECwhS1dWoN95OnR7qEEAlCD/6u2rnhWs0q7JQQVwlON
         2pjp8pjPlJA69x9bpB/TWwLwYZ0evpeNKwcu7+i57E0CfzR1pFXE4VYZssUGYxT2OMWj
         fJM7hVJjfd7Rm2ROSXN6MJOXhsrqvhg0q7Z8iCLK8x2wbWqBG8XECbwj5WGTU8//ewey
         8j10Ny3qqoVtCHbuqTZPh69p+7y5VilrNy1BqYZFdax2eFo3hYidsPapThvHQnH6KI9b
         /Kcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795690197; x=1796294997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKsMEH8dY6nrgiSxIOyCac2CumphTo4mC8nhOJyOu4Y=;
        b=bYnYOCglCDoWqIj6c7yhTkt/8+NqKRWGSYITsCwHD9DjT0IWy5uaLTp28fDSzhe7PD
         ML54FUTA+JWyGPpfrjbCiWkYeAcq3eC13pAwDQcF819dTfbS3XHTriIPwTe+lRPbEzny
         FORzlhZrQpkVaYwK3wsu+u+/fTRh3S0d2AaWpaWICDP5gt3drrY3XnM3jy3fIt8BmwjF
         MiqDbQN6xpCGqSFKouOtZwXI16ftiZhiqhGpHqcxNrFTsxgptBSA8NFvwac5jt0G6ZcG
         UBz0qsG9B3/3zMPuq+Nt64NxXFkIR31kyadNtnmvnnh39qcyoWtZyf2eI8EtZxutPLin
         FrSA==
X-Forwarded-Encrypted: i=1; AL+hErFSmAKq6XRANo/H7tLjitiD4ZkV/FeHyTyFIEmPppz8y6ROAOX60p1lRSwfzjnag88PgCtvy7/BwCzX2IUQ@vger.kernel.org
X-Gm-Message-State: APuU4Z98ppLTi4S6H5NZziWbWvROQFETLVzpIU5dBE1151CraXnWaXvY
	Rn5JjPzGZu2rS7GE6ccSapZokMDR6bx+NptO0MX1FRw+pu9novakdxU3TM6IXnal
X-Gm-Gg: AZFdTZcvrfUi2Vnuas4HnBCpo5Od7s4PlEiZQGENMqWoQH1BOHsH7eRHlB8qOTvBSu7
	0ylrMDhiTSKHjAdFBSmI82gPET7rRfknr54tpVoFpSyqgkZS7ns1PPEq3wwq3tFWAGxtuY8mIl7
	N8Hd7QZ0GlLE1fBzGf0ns99SJwB+4wE6reIOvWHf0B3zjFGGJAZHlXYOJKmjgL/R/MfkloFIJES
	8VjD4dt7e3T9pqS7HkY9j+YXC1/Y0rw9yERuhXmvl8dHZYqRmJjijldp0dKHiPvkW86uLPKciu6
	Obzz+pEx0pqWxfa4IYFxmn0NP2PRzfMyg1mTzwH8kBFzMW/d8Y77Hyf/JTDI591aS+Q3rlR4t7T
	zt9IFN7Em7DtSCM32E8hlG22zicbcaN1zfLwatrvfvtkbJRDap6ALZfuvZFfGN5IECBebjUdbrj
	Dz9RZ78mLRrxbz+o5cys0MSmJNlq2kkvHF+WAwPHswzmZElibx3Ls8RDuDq/Yi3g16oSHtDcYgB
	ou9a1/zfqHT1tCOz0vXDr/4SGNKhyq5nlrYJCzciSJkUyqJWB0Xp6v1itGt2O9D9esHq5F0mA+J
	Hspjl+iE2Kt4w5ZwW2PjB2SVyXhQ7UFuzIc8wXMnPKtkjeH65rcLszIsc0N9Fj3mEn6CpH+mf31
	MDr7T67RYayoiAq1MkkI8IlTDQ552j0ZWV/uLqSoMWw==
X-Received: by 2002:a05:600c:1113:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bba9f68bc2mr37087675e9.0.1795690196814;
        Thu, 26 Nov 2026 02:49:56 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm585028225e9.15.2026.11.26.02.49.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 02:49:56 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Brian Cain <bcain@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hexagon@vger.kernel.org (open list:QUALCOMM HEXAGON ARCHITECTURE),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] hexagon: time: prevent release of not requested region
Date: Thu, 26 Nov 2026 11:49:07 +0100
Message-ID: <20261126104914.32285-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-hexagon@vger.kernel.org
List-Id: <linux-hexagon.vger.kernel.org>
List-Post: <mailto:linux-hexagon@vger.kernel.org>
List-Help: <mailto:linux-hexagon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hexagon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hexagon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hexagon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

time_init_deferred() calls release_mem_region() on region
rtos_timer_device.resource which is rtos_timer_resources which is
statically defined.

Drop the release_mem_region().

Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 arch/hexagon/kernel/time.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/hexagon/kernel/time.c b/arch/hexagon/kernel/time.c
index 05c5d6c96d96..b6d844b2c1ef 100644
--- a/arch/hexagon/kernel/time.c
+++ b/arch/hexagon/kernel/time.c
@@ -175,9 +175,6 @@ static void __init time_init_deferred(void)
 	/*  ioremap here means this has to run later, after paging init  */
 	rtos_timer = ioremap(resource->start, resource_size(resource));
 
-	if (!rtos_timer) {
-		release_mem_region(resource->start, resource_size(resource));
-	}
 	clocksource_register_khz(&hexagon_clocksource, pcycle_freq_mhz * 1000);
 
 	/*  Note: the sim generic RTOS clock is apparently really 18750Hz  */
-- 
2.53.0

