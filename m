From: Unrau Alexander <unrau@papillon.ru>
Subject: linux 2.4 branch (sbp2 compile error)
Message-Id: <20040922152239.155fbf7a.unrau@papillon.ru>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 22 02:24:25 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

What minimal version of of 2.4 kernel supported by current ieee1394
branch linux-2.4?

I try compiling ieee1394 branch linux-2.4 rev1227 on linux kernel
2.4.19 and error occured

sbp2.c:2996: unknown field `highmem_io' specified in initializer


May be need update this code

  #if LINUX_VERSION_CODE >= LinuxVersionCode(2,4,20) || defined CONFIG_HIGHIO
      .highmem_io = 1,
  #endif

Or kernel versions below 2.4.2X not supported?

-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



