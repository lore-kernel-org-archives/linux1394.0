Message-ID: <41B94D97.8060301@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix rmmod hang when NodeMgr exits
References: <20041104164020.GC586@conscoop.ottawa.on.ca>
In-Reply-To: <20041104164020.GC586@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 10 01:27:20 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <linux1394@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:

>This patch adds a missing up() to fix a hang on the _second_ rmmod of any
>low-level driver.  If nodemgr_host_thread is waiting on hi->reset_sem when
>nodemgr_remove_host runs, nodemgr_serialize will be down()ed but never up()ed.
>This results on a hang next time nodemgr_remove_host runs.
>  
>

Removal of drivers like eth1394 hangs for me even with the patch. This 
bug is there for several kernel versions now. Does anybody know what 
might cause this hang? Or does anybody else even suffer the same issue?


 /Arne




