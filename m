From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: Dynamic ConfigROM Support
References: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net> <200306061053.21330.fgretief@sun.ac.za> <1054917913.6044.382.camel@stevek>
In-Reply-To: <1054917913.6044.382.camel@stevek>
MIME-Version: 1.0
Message-Id: <200306070004.33104.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 15:05:03 2003
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: linux1394-devel@lists.sourceforge.net

Hello Steve,

On Friday 06 June 2003 18:45, you wrote:
> Thanks for fixing some of my spelling errors in the .h file.  I've
> discovered a couple things that I don't think your code quite handles.
> One is that a leaf, directory, or CSR Offset data can be referenced by
> multiple directories (think multiple hard links to a file under
> ext2fs).  You code looks like multiple instances of the data needs to be
> created.  Appendix A.4 in IEEE 1212-2001 shows an example of this.

Yes, I know.  I have been thinking about it, but have no solution yet.
Maybe adding a 'hard-link' entity was one option I have considered.

> Another is that when code adds a CSR Offset data, it must know before
> hand where in the CSR it will be located.  This will be very difficult
> for the code creating the CSR Offset data because the location of that
> data in the CSR will most likely depend on the size of the rest of the
> CSR.

Well, I coded under the assumption that this CSR-offset data would be placed 
outside the ROM (1024) area.  I also assumed that the CSR-offset will point 
to a fixed location in CSR space.  Thus my code only take into account the 
offset from the current position in the ROM.

I was thinking along the lines of a driver having to register an area in the 
CSR for its own use.  This registration would return a fixed CSR address.  
The driver will then publish the position of its CSR area by adding a 
CSR-offset entry into the ROM.  

> To deal with this, I'm taking a slightly different approach with the
> data structures which is resulting a slightly different approach to the
> code as well.
>
> I'll try to get something new checked in later today.  I don't expect it
> to compile (it's not even part of the kernel build system yet), but
> it'll be something to look over.

I would be glad to have some new ideas to work with. 

Cheers
  Francois

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University




