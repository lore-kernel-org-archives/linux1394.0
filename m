MIME-Version: 1.0
Message-Id: <eeecde8a-5eba-49ef-b4a3-34180c365e06@app.fastmail.com>
In-Reply-To: <20231212001340.t3eo27hjbwj742q3@23.gs>
References: <20231212001340.t3eo27hjbwj742q3@23.gs>
Date: Tue, 12 Dec 2023 13:55:26 +0900
From: "Takashi Sakamoto" <o-takashi@sakamocchi.jp>
Subject: Re: Hard crash when loading firewire-ohci
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tobias Gruetzmacher <tobias-lists@23.gs>, linux1394-devel@lists.sourceforge.net

Hi,

Thanks for your report. I've already realized the issue, and been investigating it
with AMD developers[1]. You can see the detail in the message, but as long as
I know the issue appears in the following combination of hardware.

* any type of AMD Ryzen machine
* PCI(e) extension card with
    * Asmedia ASM1083/1085
    * VIA VT6306/6307/6308

I'm sorry for your inconvenience, and appreciate your patience.

[1] https://lore.kernel.org/lkml/20231107121756.GA168964@workstation.local/


Takashi Sakamoto



