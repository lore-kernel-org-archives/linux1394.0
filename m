From: Jim Westfall <jwestfall@surrealistic.net>
Subject: Re: Libiec61883 seg fault
Message-ID: <20050601232332.GB27767@surrealistic.net>
References: <4AFF08648F84D148980B76B49C334333185934@dlee05.ent.ti.com>
Mime-Version: 1.0
In-Reply-To: <4AFF08648F84D148980B76B49C334333185934@dlee05.ent.ti.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  1 16:25:49 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Curran, Dominic" <dcurran@ti.com>
Cc: Linux 1394 Development <linux1394-devel@lists.sourceforge.net>

do test-mpeg2 -r 1 > out.ts

its not very graceful about handling command line arguments and will 
segfault if they arent right.

gdb is complaining because examples/test-mpeg2 is a shell script, which 
ends up calling the real test-mpeg2 (examples/.libs/test-mpeg2).

jim

Curran, Dominic <dcurran@ti.com> wrote [06.01.05]:
> 
> Hi
> 
> I'm having some problems getting one of the libiec61883 examples to
> work.
> 
> plugreport works OK, but when I try test-mpeg2 then I get a seg fault.
> The commmand line I use is this:
> 
> # test-mpeg2 -r1 > out.ts
> 
> So I tried to debug it using gdb, but then GDB says its "not in
> executable format: File format not recognized".  Why does it say this ?
> 
> GDB has the same file format complaint about the 'plugreport' example
> but that executes OK.
> 
> I am trying to capture video from a Panasonic DVHS.
> 
> My kernel is 2.6.11.10.
> I am using libiec61883 1.0.0  &  libraw1394 1.2.0.
> 
> Thanks
> dom
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by Yahoo.
> Introducing Yahoo! Search Developer Network - Create apps using Yahoo!
> Search APIs Find out how you can build Yahoo! directly into your own
> Applications - visit http://developer.yahoo.net/?fr_______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



