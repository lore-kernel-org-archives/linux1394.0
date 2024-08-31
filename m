Date: Sat, 31 Aug 2024 02:59:45 -0700
From: Adam Goldman <adamg@pobox.com>
Subject: Re: Bug report: Mac Target Disk Mode not working in some cases
Message-ID: <ZtLpkQguwX2I19rI@iguana.24-8.net>
References: <CAFvb365w5QXB8kGizFjytkg+Ag_bY_SB5B3LhHx2wSt7dtL1TQ@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAFvb365w5QXB8kGizFjytkg+Ag_bY_SB5B3LhHx2wSt7dtL1TQ@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Ferguson <andrewferguson500@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Aug 25, 2024 at 09:31:40PM +0100, Andrew Ferguson wrote:
> I have encountered a bug in that some Macs are not detected in Linux, when
> the Mac is being used in "Target Disk Mode".
[...]
> Mac models that do not work:
> iBook G4
> Powerbook G4

Hi Andrew,

I did a quick test with kernel 6.8-rc1 and a titanium Powerbook G4 
(powerbook3,4 A1001). I held down T and turned on the Powerbook. After 
about 25 seconds, the FireWire logo appeared on the screen, and the 
drive appeared on Linux as sdb. I was able to read from the drive with 
dd.

Can you provide steps to reproduce the problem?

-- Adam



