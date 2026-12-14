Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278590;
	b=jWsA3SSa00ljnAzDogttbIm9muNJYl3fOF8CXtHPn8qpFuUcB8CSJbGc7meHV2TsyAdH
	 0N7epnKMS+ykGITLCiYh2Pas9S+jDhmfYDm/5x4bvJUeTe6XbZNvare+NmnRffD0b7fdo
	 i2kyDyW0/uGOgxffj2v4G5sxUJBEjBihPEDYZp9PYvRWtfxURA8dPp9KLSrUe6ur673RY
	 ZM6qIlaH+707MdgcQj0FhniwJB18XHwifpZaFbWVdx6BrFsx3hWY+hTQI6+tMLAK3kI1+
	 Y1Fs8e1eaMht/N2GXwe+wS8uvlSEohxVgCMa6rybHcWGt5FHWxsUPqYgRsAwM31q1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KaW6B2wHnI5r2ouEh4T1//KYtEGcSg8+5AwkcpcoOQY=;
	b=Ku3TujWY6qeDKrDEmiUqo0of12PZGOMtMexHbt6B70GYQnuPSuZgkjSGSFafJamughu/
	 U7QCvWhKilHnmMOYn+76VKBDflbDZDzOrj9/+1uVuHZId4AtMWkLhFqaHrDIBVkywY7y8
	 /XNExw7I1jj1JbZvhSbrRQxwIzI7GjfOmDEjrRjkm31HslW7KTB0SjObZ1MFpqVWkrsrt
	 F1iJvpYcxnAITcJYKey0EVLSMcPIq3PwDdS/ktmmkCVo6w3doEH1Rtl2bugkQSstLaGJg
	 tRCklv1jE4eqaacr3soD270g+9Kghp+Ye71dqBLYUcyH/p9WOlKRJ73BlnTFXE9CVuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoboJurQ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88FC606A31D
	for <linux-hexagon@vger.kernel.org>; Mon, 14 Dec 2026 20:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoboJurQ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f11b4d6484so30585ad.3
        for <linux-hexagon@vger.kernel.org>; Mon, 14 Dec 2026 12:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278589; x=1797883389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KaW6B2wHnI5r2ouEh4T1//KYtEGcSg8+5AwkcpcoOQY=;
        b=WoboJurQwec3xcUfkWrvz6lxl5iYXWeYk2YyHp10nwGnFTJemMLr1i0mGK2IDsE/4F
         Qabgz4e0lG37U2hYaHbqdevwlQuwfDQ1CbVdkU0DnATJTekyi/zuFKoctdxIw7NEL/nm
         bBnQcejIEEU4jmqNImX0LEWLKTJfIYVhlsDSnXAKN9C9i9DIvXQ+ttjbAnwwg/6pkhH7
         e9rh7OKAtuJ2Y77vV1Zi0bl7SXwBpHWtoBzpdV0HyabK0p9HPXItKNCI02cC7k8DfpcP
         /018Z/3QxPRLQ6Anwofz2Xn7JLUyshBeM3sRVSNBlMpSDt+BPKgerwRSBTBuDV+AVz/d
         qCQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278589; x=1797883389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KaW6B2wHnI5r2ouEh4T1//KYtEGcSg8+5AwkcpcoOQY=;
        b=NcHv0XnJ0EMlAJyYjqqnmai5xpewFlkEXwOloeuF7FkyVoZiRQSNl3T5cQeW8R3aYi
         0JvkJAftL0lRXhQ5rphY9jLgQXcTBpyufaGy5V5XmFmmnYd2iUYJxyMKtA1Vgx4sny6f
         g+fbKZOP76nyr3FSRI8VWpTKiq5mfobKCrmKH5cwuCsKTgu4iNM+7VnbZYkZ7IgzHgc5
         1h7S0gZUHKkePGBciFLK8qCiS+54jXhbHYzB4Ye3pNj3gvH4TZNBuKwTeWw1HTfU9dtp
         rNqdtcFa5WmXKtKAXgfnzn009gwQMfirpEIir3lonsLkJC/65lVyYeO8BsFe3ygi8Pia
         PC6A==
X-Gm-Message-State: AB4q+uFb12hUsgRCm3Xy9Tb9suFxVyoDAx/4FQN/coALRuwyz9+jwZ2x
	MXCesIZMqOQmjEX9tBNgtre1b+CYQD3aUcjme0mqpBNgFzJGdEgWMlKJT0eGQSNG
X-Gm-Gg: AZFdTZdfH4aQgNB3PhqhEg47pEjcaxwM/HFo3EtINMVlHrSqh6fK5ruG4jJstb3bUCH
	Ozfi0aiyV/hf/WN5p6ptnGFvH3TskBnE12B0WpwnX0r1AUtLco04n4CDw8ursV6HrCqaHvb9let
	1moaYeEOivCizDNTmi4VcB2CYh9ejY7PLrOZLgFvv/oZxCrg6c/3i1HpVnRrUD2FIN5IRnW0HPW
	Ep/raixxbx/gY68YVD7bfoQ4N8UTnEy9Yf4FD1iwBgzJ3kzVFPVPkH9o1M0pg1YbB/2B2te9lPe
	OFcLxEe+BirLK+PQtz2g5YgP7qmV2eHpJTvaPBBIXIvZyFXCA07qZcZ4IS8Ba7BmqvgLApcCQCM
	yaWGuhSviB4VriKw+wf9HGdGj1wjNvPd9jR/zqFmyqTJeZ+TsLbDpbwLxB5GZK8M2hXfX2FSW3z
	lbbYy7kTVpdyRkVdnBljh6Oio2kv8nimpvnW0b7bVj7XX/cJwdq18L96ZzAz6slo7VOBcCEJpd7
	I6kddkx8LOYmN8rJSI1l73hgYMScFUrWwNdrdxlJg8suhBd5Gq9/HbnPCVrE8QieSVnwSCj+VyM
	AI+k6gEF9NJvNabpOFlCGWLJZdsxz3tp8f+2WlIK
X-Received: by 2002:a17:903:234e:b0:2ef:da10:beaa with SMTP id d9443c01a7336-2f49a7d9e2emr128705255ad.1.1797278588787;
        Mon, 14 Dec 2026 12:03:08 -0800 (PST)
Received: from lima-ssd ([104.28.255.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e18sm53062425ad.44.2026.12.14.12.03.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:03:08 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Brian Cain <bcain@kernel.org>
Cc: linux-hexagon@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: [PATCH] hexagon: emulate 1-byte and 2-byte cmpxchg()
Date: Tue, 15 Dec 2026 04:02:33 +0800
Message-ID: <20261214200233.160385-1-zwwe1f@gmail.com>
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

arch_cmpxchg() always does a 32-bit memw_locked at ptr, whatever the
size of *ptr. For a 1-byte or 2-byte object, the compare then includes
the bytes that follow it. If they are not zero, nothing is stored, but
the return value, truncated to the size of *ptr, equals old, so the
caller sees a successful exchange. If ptr is not 4-byte aligned, the
access is also misaligned.

An allmodconfig build has four callers like this. Each records the
first I/O error with cmpxchg(&status, 0, error) on a 1-byte
blk_status_t (blk-crypto-fallback, fscrypt, XFS and btrfs), so on
Hexagon the error can be lost. Sashiko found the problem on a new
1-byte cmpxchg() in the NVMe host driver, queued for 7.5.

Do what ARC does: select ARCH_NEED_CMPXCHG_1_EMU and dispatch on the
size, with cmpxchg_emu_u8() for 1 byte, cmpxchg_emu_u16() for 2 bytes,
the existing memw_locked sequence for 4 bytes, and a build error for
any other size.

Fixes: 99a70aa051d2 ("Hexagon: Add processor and system headers")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-267323@kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Tested with a userspace program under qemu-hexagon 10.2.1, built with
clang 21.1.8, that includes the macros from asm/cmpxchg.h and
lib/cmpxchg-emu.c. It checks a bool at offsets 0 and 2 of a word, a u8
at offset 3, a u16 at offset 2 and a u32. Before this patch 6 of its
19 checks fail: the bool, u8 and u16 cases report success but store
nothing. With it all 19 pass. I can send the program if it helps.

With LLVM=1, defconfig with the four callers enabled links, and
blk_crypto_fallback_encrypt_endio() calls cmpxchg_emu_u8(). allmodconfig
builds without warnings except the existing clone3() #warning in
kernel/fork.c, which CONFIG_WERROR turns into an error. The four
callers were found by building allmodconfig with
_Static_assert(sizeof(*ptr) == 4) in arch_cmpxchg(). Not tested on
hardware or in a full-system emulator.

checkpatch says 'new' is not used in __arch_cmpxchg32(); the lines that
use it are outside the diff context.

Claude Code (Claude Opus 5.5, an AI coding assistant) found the
callers, and wrote the patch, this changelog and the test, after I
asked it to fix what Sashiko reported. I reviewed them.

 arch/hexagon/Kconfig               |  1 +
 arch/hexagon/include/asm/cmpxchg.h | 35 +++++++++++++++++++++++++++++-
 2 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/arch/hexagon/Kconfig b/arch/hexagon/Kconfig
index b48491140013..cba28baaa4dd 100644
--- a/arch/hexagon/Kconfig
+++ b/arch/hexagon/Kconfig
@@ -7,6 +7,7 @@ config HEXAGON
 	select ARCH_32BIT_OFF_T
 	select ARCH_HAS_DELAY_TIMER
 	select ARCH_HAS_SYNC_DMA_FOR_DEVICE
+	select ARCH_NEED_CMPXCHG_1_EMU
 	select ARCH_NO_PREEMPT
 	select ARCH_WANT_FRAME_POINTERS
 	select DMA_GLOBAL_POOL
diff --git a/arch/hexagon/include/asm/cmpxchg.h b/arch/hexagon/include/asm/cmpxchg.h
index e6114e713db9..de6ffc7364db 100644
--- a/arch/hexagon/include/asm/cmpxchg.h
+++ b/arch/hexagon/include/asm/cmpxchg.h
@@ -8,6 +8,9 @@
 #ifndef _ASM_CMPXCHG_H
 #define _ASM_CMPXCHG_H
 
+#include <linux/build_bug.h>
+#include <linux/types.h>
+#include <linux/cmpxchg-emu.h>
 #include <asm-generic/cmpxchg-local.h>
 
 /*
@@ -51,9 +54,12 @@ __arch_xchg(unsigned long x, volatile void *ptr, int size)
  *  see rt-mutex-design.txt; cmpxchg supposedly checks if *ptr == A and swaps.
  *  looks just like atomic_cmpxchg on our arch currently with a bunch of
  *  variable casting.
+ *
+ *  memw_locked loads and stores 32 bits, so this is only right for
+ *  4-byte objects; arch_cmpxchg() below emulates 1 and 2 bytes.
  */
 
-#define arch_cmpxchg(ptr, old, new)				\
+#define __arch_cmpxchg32(ptr, old, new)				\
 ({								\
 	__typeof__(ptr) __ptr = (ptr);				\
 	__typeof__(*(ptr)) __old = (old);			\
@@ -74,6 +80,33 @@ __arch_xchg(unsigned long x, volatile void *ptr, int size)
 	__oldval;						\
 })
 
+#define arch_cmpxchg(ptr, old, new)					\
+({									\
+	__typeof__(ptr) _p_ = (ptr);					\
+	__typeof__(*(ptr)) _o_ = (old);					\
+	__typeof__(*(ptr)) _n_ = (new);					\
+	__typeof__(*(ptr)) _prev_;					\
+									\
+	switch (sizeof(*(_p_))) {					\
+	case 1:								\
+		_prev_ = (__typeof__(*(ptr)))cmpxchg_emu_u8(		\
+			(volatile u8 *__force)_p_, (uintptr_t)_o_,	\
+			(uintptr_t)_n_);				\
+		break;							\
+	case 2:								\
+		_prev_ = (__typeof__(*(ptr)))cmpxchg_emu_u16(		\
+			(volatile u16 *__force)_p_, (unsigned long)_o_,	\
+			(unsigned long)_n_);				\
+		break;							\
+	case 4:								\
+		_prev_ = __arch_cmpxchg32(_p_, _o_, _n_);		\
+		break;							\
+	default:							\
+		BUILD_BUG();						\
+	}								\
+	_prev_;								\
+})
+
 #define arch_cmpxchg_local(ptr, o, n)					\
 	((__typeof__(*(ptr)))__generic_cmpxchg_local((ptr),		\
 			(unsigned long)(o), (unsigned long)(n), sizeof(*(ptr))))

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.0

