From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20050201205435.GZ18202@conscoop.ottawa.on.ca>
Subject: Re: [PATCH 1/11] Remove "select NET"
Message-ID: <10342.1107328514@www14.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 23:17:16 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

> On Tue, Feb 01, 2005 at 12:04:41PM -0800, Randy.Dunlap wrote: 
>  
> > NET is selected because the linux1394 core uses SKBs. 
>  
> OK.  Should we add 
> select NET 
> or go with 
> depends on (PCI && NET) || BROKEN 
              ^^^ 
 
Wasn't there a few weeks ago a patch for the 1394 driver to make it work 
without PCI, e.g. for embedded devices ? What has happened with this 
patch ? 
 
Bye 
Alex 
 

-- 
Sparen beginnt mit GMX DSL: http://www.gmx.net/de/go/dsl



