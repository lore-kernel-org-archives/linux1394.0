From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Problem solved. Was: IRM on Sony/Samsung Notebook not usable from remote
Message-ID: <20041116134838.GA9886@localhost>
References: <41948BB3.4050407@mpifr-bonn.mpg.de> <4199F856.C730AB74@mpifr-bonn.mpg.de>
Mime-Version: 1.0
In-Reply-To: <4199F856.C730AB74@mpifr-bonn.mpg.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 16 05:49:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Edmund Nu?baum <en@mpifr-bonn.mpg.de>
Cc: linux1394-devel@lists.sourceforge.net

Reply to the mail from Edmund Nu?baum (en@mpifr-bonn.mpg.de):

> Hello,
> 
> the problem is solved. For allocating isoc channels, I was 
> getting the contents of the two channel available registers 
> by reading a block of two quadlets.
> 
> Block read works, if I read CSRs of the local node. It also 
> works if I read CSRs of my beautiful Mindready embedded
> boards. But it does not necessarily work in general.
> 
> So now I read the two IRM channel available regs by two
> seperate async reads. And the world of firewire is fine
> again.
> 
> Sorry for any inconvenience

Note: You should not access these registers with normal read/write requests. 

You should issue a compare and swap command instead. 

If you get the sources of my unicap project ( http://sf.net/projects/unicap ) there is a file called "1394util.c" somwhere in the source tree which contains 
my way of allocation isoch resources ( channel and bandwidth ). 

-Arne










> 
> eddy nussbaum
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: InterSystems CACHE
> FREE OODBMS DOWNLOAD - A multidimensional database that combines
> robust object and relational technologies, making it a perfect match
> for Java, C++,COM, XML, ODBC and JDBC. www.intersystems.com/match8
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



