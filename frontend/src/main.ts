import { bootstrapApplication } from '@angular/platform-browser';
import { provideZoneChangeDetection } from '@angular/core';
import { AppComponent } from './app/app.component';
import { provideRouter } from '@angular/router';
import { provideHttpClient } from '@angular/common/http';
import { provideAnimationsAsync } from '@angular/platform-browser/animations/async';
import { routes } from './app/app.routes';

bootstrapApplication(AppComponent, {
  providers: [
    // Angular 21 no usa zone.js por defecto y los componentes dependen de él para refrescar la vista
    provideZoneChangeDetection(),
    provideRouter(routes),
    provideHttpClient(),
    provideAnimationsAsync()
  ]
}).catch((err: any) => console.error(err));
