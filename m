Subject: Re: Dynamic ConfigROM Support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200306061053.21330.fgretief@sun.ac.za>
References: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net>
	<20030604192901.GF10102@phunnypharm.org> <1054765692.6044.301.camel@stevek>
	 <200306061053.21330.fgretief@sun.ac.za>
Message-Id: <1054917913.6044.382.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 09:46:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Francois,
Thanks for fixing some of my spelling errors in the .h file.  I've
discovered a couple things that I don't think your code quite handles. 
One is that a leaf, directory, or CSR Offset data can be referenced by
multiple directories (think multiple hard links to a file under
ext2fs).  You code looks like multiple instances of the data needs to be
created.  Appendix A.4 in IEEE 1212-2001 shows an example of this.

Another is that when code adds a CSR Offset data, it must know before
hand where in the CSR it will be located.  This will be very difficult
for the code creating the CSR Offset data because the location of that
data in the CSR will most likely depend on the size of the rest of the
CSR.

To deal with this, I'm taking a slightly different approach with the
data structures which is resulting a slightly different approach to the
code as well.

I'll try to get something new checked in later today.  I don't expect it
to compile (it's not even part of the kernel build system yet), but
it'll be something to look over.


On Fri, 2003-06-06 at 01:53, Francois Retief wrote:
> Hello Steve,
> 
> Here is a patch to include ROM parsing in csr1212.  
> 
> The patch also include a number of endian fix-ups.  Can you please apply it to 
> the repository?
> 
> Cheers
>   Francois Retief
> 
> -- 
> Francois Retief
> Tel. (021) 808-4472
> http://www.esl.ee.sun.ac.za
> ESL, Dept. E&E Engineering
> Stellenbosch University
> ----
> 


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




