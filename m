From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: ISO behavior goes downhill :(
Message-ID: <20021122151733.A3985@morpheus>
References: <3DDE845F.1040906@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3DDE845F.1040906@keyww.com>; from tgriggs@keyww.com on Fri, Nov 22, 2002 at 11:24:15AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 22 12:18:21 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Hi Travis, thanks for testing.

> fray again. I've gotten the latest trunk versions of both libraw and 
> ieee1394 just this morning and rebuilt everything (I'm assuming here 
> that all of the rawiso branches have been moved to the trunks, I thought 
> I saw emails to that effect).

Yes, the branches are gone now. Everything is in trunk.

I think I see the problem with your program. You are alternately
calling raw1394_loop_iterate() on one handle and then the next. This
won't work, because raw1394_loop_iterate() waits for an event to
happen before returning. If an event happens on a handle that is not
being waited for, you'll miss it.

Just to be sure, run 'strace satsend'. If my theory is correct, it
will hang up in a call to read(). (also, as always check your kernel
log - /var/log/messages or whatever your distro uses - rawiso will
always write something there if a serious error happens)

The solution is to use poll() (or select) to multiplex the two
handles. Your main loop needs to look something like this (untested
code):

while(1) {
	struct pollfd pfd[NUM_CHANNELS];

	for(int i = 0; i < NUM_CHANNELS; i++) {
		pfd[i].fd = raw1394_get_fd(handles[i]);
		pfd[i].events = POLLIN;
		pfd[i].revents = 0;
	}

	if((poll(&pfd[0], NUM_CHANNELS, -1) == -1) && (errno != EINTR)) {
		// error
	}

	for(int i = 0; i < NUM_CHANNELS; i++) {
		if(pfd[i].revents & POLLIN) {
			raw1394_loop_iterate(handles[i]);
		}
	}
}

Regards,
Dan



