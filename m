From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: dv1394 receive integrity restored
Message-ID: <20021026164848.A16727@morpheus>
References: <1035647798.700.20.camel@kino.dennedy.org> <1035657768.673.2.camel@kino.dennedy.org> <20021026150335.A16586@morpheus> <1035659974.698.20.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1035659974.698.20.camel@kino.dennedy.org>; from dan@dennedy.org on Sat, Oct 26, 2002 at 03:19:34PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 13:49:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> No, I don't know how to save the error to run it through ksymoops. It is
> not saving it to my kern.log, maybe because I am testing it in single
> user mode?

Could be; also try looking in /var/log/messages, /var/log/debug, etc.

If you can see the stack addresses on screen, you can write them down
and manually pass them to ksymoops. (or even look them up in
/proc/ksyms yourself). Usually only the first 3-4 addresses are
relevant.

Sometimes you get bogus addresses when the oops occurs in a kernel
module. If that appears to be the case, try compiling dv1394 into the
kernel.

> I can setup my spare PC as a serial debugger--gotta look for
> a howto.

Once you have a cable hooked up, you'll have to enable the "serial
console" option in your kernel config. Then there is a boot parameter
you need to pass to the kernel - it's something like
"console=ttyS01,9600", I forget exactly (check the howto). Finally
you'll need to run a terminal program on the console machine to read
the output. (I use miniterm for this, but I hate it with a vengeance -
it's a throwback to the DOS era - there must be a better program...)

Note that when the serial console is set up, printk() will block until
all of the data goes out the serial port. This can slow your system
down a bit if you are printing lots of stuff to the console. (normally
printk() can be considered an asynchronous function - which is why you
don't always see certain oopses without the serial console!)

If all else fails, you might want to check out one of the newer kernel
debugging projects like Linux Kernel Crash Dumps.

BTW, make sure you enable all "kernel debugging" options in your
kernel config. This will give more detailed panic messages. (if
panic() happens without kernel debugging enabled, all you will see is
"Invalid Instruction: 0000")

Regards,
Dan



