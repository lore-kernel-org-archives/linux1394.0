From: a.neundorf-work@gmx.net
MIME-Version: 1.0
Subject: state of arm_[gs]et_buf() and iso recv mode patches ?
Message-ID: <15398.1063606302@www29.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 14 23:14:02 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
what's the state of the patches of Alxander Unrau (raw1394_arm_set_buf() and

raw1394_arm_get_buf()), for setting/getting the contents on an arm-mapped 
memory area ? As far as I remember there was consensus that they should be 
committed into svn. Will it happen ? 
 
How is the work with the two iso receive modes going ? (OHCI 
packet-per-buffer vs. BUFFER_FILL).  I think there was a mail that there is
no 
equivalent for lynx cards. Nevertheless I would like to see this feature go
in, 
since my app depends on it. 
 
Bye 
Alex 
 

-- 
COMPUTERBILD 15/03: Premium-e-mail-Dienste im Test
--------------------------------------------------
1. GMX TopMail - Platz 1 und Testsieger!
2. GMX ProMail - Platz 2 und Preis-Qualitätssieger!
3. Arcor - 4. web.de - 5. T-Online - 6. freenet.de - 7. daybyday - 8. e-Post




