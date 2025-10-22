Date: Tue, 21 Oct 2025 23:36:42 -0700
From: Adam Goldman <adamg@pobox.com>
Subject: Re: [PATCH 0/4] firewire: ohci: remove obsolete module-level debug
 parameter
Message-ID: <aPh7euUDRQFGeMkz@iguana.24-8.net>
References: <20250821003017.186752-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20250821003017.186752-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Aug 21, 2025 at 09:30:13AM +0900, Takashi Sakamoto wrote:
> The "firewire-ohci" module has long provided a "debug" parameter that
> enabled debug logging by calling printk() from hardIRQ context.
> 
> Between v6.11 and v6.12, a series of tracepoints events have been added as
> a more suitable alternative. Since v6.12, a commit cd7023729877
> ("firewire: ohci: deprecate debug parameter") has already marked the
> parameter as deprecated.
> 
> This series removes the parameter, as its functionality is now fully
> covered by tracepoints.

Hi Takashi,

Now that the "debug" parameter has been removed, can you provide 
instructions for using tracepoints? For example, what is the new 
procedure instead of adding "debug=7" to the module command line? What 
is the equivalent to 
"echo -1 > /sys/module/firewire_ohci/parameters/debug"?

-- Adam



