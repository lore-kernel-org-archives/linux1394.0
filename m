Subject: kernel preempt patch
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1051348224.22836.4.camel@ha008>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 25 14:10:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>
Cc: Linux1394dev <linux1394-user@lists.sourceforge.net>

I am unable to locate the original message regarding ieee1394
compatibility with the kernel preempt patch. The solution is to add
"#include <linux/sched.h>" to drivers/ieee1394/csr.h. I'll add this to
Subversion as soon as I get my new desktop at work setup with svn or
until someone beats me to it. 

+-DRD-+





