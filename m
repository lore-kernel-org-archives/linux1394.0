From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: [PATCH 3/3] raw1394: sysfs support via class_simple
References: <4196D308.60801@gentoo.org>
In-Reply-To: <4196D308.60801@gentoo.org>
MIME-Version: 1.0
Message-Id: <200411140142.56071.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 13 22:44:00 2004
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org
Cc: Daniel Drake <dsd@gentoo.org>, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

On Saturday 13 November 2004 10:37 pm, Daniel Drake wrote:
> Adds basic sysfs support for udev etc.
> Ideally we should link into the ieee1394 sysfs class, but it doesn't seem 
> extensible in that manner.

Hmm, with the exception of raw1394, the rest of ieee1394 subsystem does
not need its own classes as 1394 devices hook up into other subsystems
(SCSI, NET) and are classified with the rest of the devices in those
systems. After all userspace does not really care whether eth0 is on
PCI, ISA or IEEE1394, all it needs to know that it is just another network
interface. Am I missing something?
 
> For now, class_simple will do.
> 
> Depends on the previous whitespace fix patch.
> 
> Signed-off-by: Daniel Drake <dsd@gentoo.org>
> 

-- 
Dmitry



